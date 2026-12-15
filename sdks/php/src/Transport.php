<?php
// Hand-written (see .openapi-generator-ignore). The part of the Roamify client that is not one method per route:
// options, building a request with the generated Api classes, sending it, and reading the answer or the error.

declare(strict_types=1);

namespace Roamify;

use GuzzleHttp\Client;
use GuzzleHttp\ClientInterface;
use GuzzleHttp\Exception\GuzzleException;
use GuzzleHttp\HandlerStack;
use GuzzleHttp\Psr7\Utils;
use GuzzleHttp\RequestOptions;
use Psr\Http\Message\RequestInterface;
use Psr\Http\Message\ResponseInterface;
use Roamify\Model\ModelInterface;

/**
 * @internal Made by the Roamify client; use the client, not this class.
 */
final class Transport
{
    private const OPTIONS = ['apiKey', 'environment', 'baseUrl', 'maxRetries', 'timeout', 'handler'];

    public readonly string $baseUrl;
    public readonly float $timeout;
    private readonly string $apiKey;
    private readonly Configuration $config;
    private readonly ClientInterface $http;
    /** @var array<class-string, object> */
    private array $apis = [];

    /**
     * @param string|array<string, mixed>|null $options
     */
    public function __construct(string|array|null $options = null)
    {
        $settings = is_string($options) ? ['apiKey' => $options] : ($options ?? []);
        $unknown = array_diff(array_keys($settings), self::OPTIONS);
        if ($unknown !== []) {
            throw new \InvalidArgumentException('Unknown Roamify option(s): ' . implode(', ', $unknown) . '. Use ' . implode(', ', self::OPTIONS) . '.');
        }

        $apiKey = $settings['apiKey'] ?? self::environmentVariable('ROAMIFY_API_KEY');
        if (!is_string($apiKey) || trim($apiKey) === '') {
            throw new \InvalidArgumentException(
                "Missing Roamify API key. Pass it as new Roamify('your-access-token') or set the ROAMIFY_API_KEY environment variable. "
                . 'The key is the Access Token from the Roamify Partner Portal (API Keys).'
            );
        }
        $this->apiKey = $apiKey;

        $environment = $settings['environment'] ?? 'production';
        if (!is_string($environment) || !array_key_exists($environment, Roamify::ENVIRONMENTS)) {
            $shown = is_string($environment) ? $environment : get_debug_type($environment);
            throw new \InvalidArgumentException("Unknown Roamify environment \"{$shown}\". Use 'production' or 'development', or pass baseUrl.");
        }
        $baseUrl = $settings['baseUrl'] ?? Roamify::ENVIRONMENTS[$environment];
        if (!is_string($baseUrl) || !preg_match('#^https?://#i', $baseUrl)) {
            throw new \InvalidArgumentException('baseUrl must be an http(s) URL, for example https://api-dev.getroamify.com.');
        }
        $this->baseUrl = rtrim($baseUrl, '/');

        $maxRetries = $settings['maxRetries'] ?? 0;
        if (!is_int($maxRetries) || $maxRetries < 0) {
            throw new \InvalidArgumentException('maxRetries must be a whole number, 0 or more.');
        }
        $timeout = $settings['timeout'] ?? 60;
        if ((!is_int($timeout) && !is_float($timeout)) || $timeout <= 0) {
            throw new \InvalidArgumentException('timeout must be a number of seconds above 0.');
        }
        $this->timeout = (float) $timeout;
        $handler = $settings['handler'] ?? null;
        if ($handler !== null && !is_callable($handler)) {
            throw new \InvalidArgumentException('handler must be a Guzzle handler (a callable or a HandlerStack).');
        }

        $this->config = (new Configuration())
            ->setHost($this->baseUrl)
            ->setAccessToken($apiKey)
            ->setUserAgent(Roamify::USER_AGENT)
            ->setBooleanFormatForQueryString(Configuration::BOOLEAN_FORMAT_STRING);

        // A stack of the caller's is copied, so this client's retry layer never reaches other clients sharing it.
        $stack = $handler instanceof HandlerStack ? clone $handler : HandlerStack::create($handler);
        if ($maxRetries > 0) {
            $stack->push(Retry::middleware($maxRetries), 'roamify_retry');
        }
        // Every answer comes back as a response; call() decides what is an error.
        $this->http = new Client(['handler' => $stack, RequestOptions::HTTP_ERRORS => false]);
    }

    /**
     * Sends one API call and returns its answer read as the route's response model.
     *
     * $route: api (generated Api class), operation (operationId), path (name => value), query (API name => schema type),
     * body (the generated argument name), bodyType (its model class) and returns (the response model class).
     *
     * @param array<string, mixed> $route
     * @param array<string, mixed> $query
     * @param array<string, mixed> $options
     */
    public function call(array $route, array $query = [], mixed $body = null, array $options = []): mixed
    {
        $request = $this->request($route, $query, $body, $options);
        $timeout = $options['timeout'] ?? $this->timeout;

        try {
            $response = $this->http->send($request, [RequestOptions::TIMEOUT => $timeout]);
        } catch (GuzzleException $error) {
            $answer = method_exists($error, 'getResponse') ? $error->getResponse() : null;
            if ($answer instanceof ResponseInterface) {
                throw RoamifyException::fromResponse($answer, $error);
            }
            throw new RoamifyException('Network error: ' . $error->getMessage(), null, null, null, [], $error);
        }

        $status = $response->getStatusCode();
        if ($status < 200 || $status > 299) {
            throw RoamifyException::fromResponse($response);
        }
        return self::read($response, $route['returns']);
    }

    /**
     * @param array<string, mixed> $route
     * @param array<string, mixed> $query
     * @param array<string, mixed> $options
     */
    private function request(array $route, array $query, mixed $body, array $options): RequestInterface
    {
        $unknown = array_diff(array_keys($options), ['timeout']);
        if ($unknown !== []) {
            throw new \InvalidArgumentException('Unknown call option(s): ' . implode(', ', $unknown) . '. Calls take timeout.');
        }
        if (isset($options['timeout']) && ((!is_int($options['timeout']) && !is_float($options['timeout'])) || $options['timeout'] <= 0)) {
            throw new \InvalidArgumentException('timeout must be a number of seconds above 0.');
        }

        $declared = $route['query'] ?? [];
        $unknown = array_diff(array_keys($query), array_keys($declared));
        if ($unknown !== []) {
            $allowed = $declared === [] ? 'none' : implode(', ', array_keys($declared));
            throw new \InvalidArgumentException("Unknown query parameter(s) for {$route['operation']}: " . implode(', ', $unknown) . ". Allowed: {$allowed}.");
        }

        // Named arguments of the generated <operation>Request() method. A parameter left out is passed as null, so it is not
        // sent and the API applies its own default. Path values are set last: a query key can never replace them.
        $arguments = [];
        foreach ($declared as $name => $type) {
            $arguments[$name] = array_key_exists($name, $query) ? self::queryValue($query[$name]) : null;
        }
        foreach ($route['path'] ?? [] as $name => $value) {
            $arguments[$name] = $value;
        }
        $json = null;
        if (isset($route['body'])) {
            if ($body instanceof ModelInterface) {
                $arguments[$route['body']] = $body;
            } else {
                // A plain array is sent as it is, so a field the model does not know yet still reaches the API.
                $arguments[$route['body']] = new $route['bodyType']();
                $json = self::encode($body);
            }
        }

        try {
            /** @var RequestInterface $request */
            $request = $this->api($route['api'])->{$route['operation'] . 'Request'}(...$arguments);
        } catch (\InvalidArgumentException $error) {
            throw new \InvalidArgumentException("Invalid arguments for {$route['operation']}: " . $error->getMessage(), 0, $error);
        }
        if ($json !== null) {
            $request = $request->withBody(Utils::streamFor($json))->withHeader('Content-Type', 'application/json');
        }
        // Sent on every call, also on the public endpoints (the API ignores it there).
        return $request
            ->withHeader('Authorization', 'Bearer ' . $this->apiKey)
            ->withHeader('User-Agent', Roamify::USER_AGENT);
    }

    private function api(string $class): object
    {
        return $this->apis[$class] ??= new $class($this->http, $this->config);
    }

    private static function queryValue(mixed $value): mixed
    {
        if ($value instanceof \BackedEnum) {
            return $value->value;
        }
        if ($value instanceof \DateTimeInterface) {
            return $value->format(\DateTimeInterface::ATOM);
        }
        if (is_bool($value)) {
            // The API reads true/false (the generator's default would send 1/0).
            return $value ? 'true' : 'false';
        }
        return $value;
    }

    /** @param array<array-key, mixed> $body */
    private static function encode(array $body): string
    {
        if ($body === []) {
            return '{}';
        }
        try {
            return json_encode(self::sanitize($body), JSON_THROW_ON_ERROR | JSON_UNESCAPED_SLASHES | JSON_PRESERVE_ZERO_FRACTION);
        } catch (\JsonException $error) {
            throw new \InvalidArgumentException('The body could not be written as JSON: ' . $error->getMessage(), 0, $error);
        }
    }

    private static function sanitize(mixed $value): mixed
    {
        if ($value instanceof ModelInterface) {
            return ObjectSerializer::sanitizeForSerialization($value);
        }
        if ($value instanceof \BackedEnum) {
            return $value->value;
        }
        if ($value instanceof \DateTimeInterface) {
            return $value->format(\DateTimeInterface::ATOM);
        }
        if (is_array($value)) {
            return array_map(self::sanitize(...), $value);
        }
        return $value;
    }

    /** The answer read as the route's response model; an untyped `data` (esims.provision, esims.list) stays plain JSON (arrays). */
    private static function read(ResponseInterface $response, string $type): mixed
    {
        $status = $response->getStatusCode();
        $content = (string) $response->getBody();
        try {
            $data = json_decode($content, false, 512, JSON_THROW_ON_ERROR);
            $result = ObjectSerializer::deserialize($data, '\\' . ltrim($type, '\\'), $response->getHeaders());
        } catch (\Throwable $error) {
            throw new RoamifyException("The answer (HTTP {$status}) could not be read: " . $error->getMessage(), $status, null, $content, $response->getHeaders(), $error);
        }
        if (!$result instanceof $type) {
            throw new RoamifyException("The answer (HTTP {$status}) is not a {$type}.", $status, null, $content, $response->getHeaders());
        }
        if (($type::openAPITypes()['data'] ?? null) === 'mixed') {
            $plain = json_decode($content, true);
            $result->setData(is_array($plain) ? ($plain['data'] ?? null) : null);
        }
        return $result;
    }

    private static function environmentVariable(string $name): ?string
    {
        $value = getenv($name);
        if (is_string($value) && $value !== '') {
            return $value;
        }
        $value = $_ENV[$name] ?? $_SERVER[$name] ?? null;
        return is_string($value) && $value !== '' ? $value : null;
    }
}
