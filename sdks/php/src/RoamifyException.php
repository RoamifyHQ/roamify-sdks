<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

use Psr\Http\Message\ResponseInterface;

/**
 * The one error every Roamify call throws: a non-2xx answer, a network error or an answer that could not be read.
 *
 * getCode() is the HTTP status (0 when there was no answer); the API's string code (for example REFUND_NOT_ELIGIBLE on
 * the refund endpoints) is getErrorCode().
 *
 * The error actually thrown is a subclass chosen by status (see forStatus()), so one case can be caught without reading
 * the status: BadRequestException (400), AuthenticationException (401, or a 404 "API key not found"),
 * PermissionDeniedException (403), NotFoundException (any other 404), ConflictException (409),
 * UnprocessableEntityException (422), RateLimitException (429), InternalServerException (500 and above),
 * ApiConnectionException (no answer) and ApiTimeoutException (timed out; also an ApiConnectionException). Any other
 * status throws this class itself.
 */
class RoamifyException extends \RuntimeException
{
    /**
     * @param array<string, string[]> $headers
     */
    public function __construct(
        string $message,
        private readonly ?int $status = null,
        private readonly ?string $errorCode = null,
        private readonly mixed $body = null,
        private readonly array $headers = [],
        ?\Throwable $previous = null,
    ) {
        parent::__construct($message, $status ?? 0, $previous);
    }

    /** The error read from a non-2xx answer: message from `message`, else `error`, else the HTTP reason. */
    public static function fromResponse(ResponseInterface $response, ?\Throwable $previous = null): self
    {
        $status = $response->getStatusCode();
        $text = (string) $response->getBody();
        $json = $text === '' ? null : json_decode($text, true);
        $body = is_array($json) ? $json : ($text === '' ? null : $text);

        $message = null;
        $code = null;
        if (is_array($json)) {
            foreach (['message', 'error'] as $field) {
                if (isset($json[$field]) && is_string($json[$field]) && $json[$field] !== '') {
                    $message = $json[$field];
                    break;
                }
            }
            if (isset($json['code']) && (is_string($json['code']) || is_int($json['code']))) {
                $code = (string) $json['code'];
            }
        }
        $message ??= $response->getReasonPhrase() !== '' ? $response->getReasonPhrase() : "HTTP {$status}";

        return self::forStatus($status, $message, $code, $body, $response->getHeaders(), $previous);
    }

    /**
     * The error for an answer with this status (null: no answer arrived), as the named subclass that matches it.
     *
     * @param array<string, string[]> $headers
     */
    public static function forStatus(
        ?int $status,
        string $message,
        ?string $errorCode = null,
        mixed $body = null,
        array $headers = [],
        ?\Throwable $previous = null,
    ): self {
        $class = self::classFor($status, $errorCode, $message);
        return new $class($message, $status, $errorCode, $body, $headers, $previous);
    }

    /** The error for a request that got no answer: an ApiTimeoutException when it timed out, else an ApiConnectionException. */
    public static function fromNetworkError(\Throwable $error): ApiConnectionException
    {
        if (self::isTimeout($error)) {
            return new ApiTimeoutException('Request timed out: ' . $error->getMessage(), null, null, null, [], $error);
        }
        return new ApiConnectionException('Network error: ' . $error->getMessage(), null, null, null, [], $error);
    }

    /** @return class-string<self> */
    private static function classFor(?int $status, ?string $errorCode, string $message): string
    {
        if ($status === null || $status === 0) {
            return ApiConnectionException::class;
        }
        if ($status >= 500) {
            return InternalServerException::class;
        }
        return match ($status) {
            400 => BadRequestException::class,
            401 => AuthenticationException::class,
            403 => PermissionDeniedException::class,
            // An unknown access token answers 404 "API key not found".
            404 => $errorCode === 'API_KEY_NOT_FOUND' || stripos($message, 'api key not found') !== false
                ? AuthenticationException::class
                : NotFoundException::class,
            409 => ConflictException::class,
            422 => UnprocessableEntityException::class,
            429 => RateLimitException::class,
            default => self::class,
        };
    }

    /**
     * Whether a transfer error (or one it wraps) is a timeout: cURL reports errno 28 (CURLE_OPERATION_TIMEDOUT) in the
     * handler context; the stream handler only says so in the message.
     */
    private static function isTimeout(\Throwable $error): bool
    {
        for ($e = $error; $e !== null; $e = $e->getPrevious()) {
            if (method_exists($e, 'getHandlerContext')) {
                $context = $e->getHandlerContext();
                if (is_array($context) && ($context['errno'] ?? null) === 28) {
                    return true;
                }
            }
            if (preg_match('/cURL error 28:|timed out|time-?out/i', $e->getMessage()) === 1) {
                return true;
            }
        }
        return false;
    }

    /** The HTTP status, or null when no answer came (network error). */
    public function getStatus(): ?int
    {
        return $this->status;
    }

    /** The API's error code, for example REFUND_NOT_ELIGIBLE; null when the answer has none. */
    public function getErrorCode(): ?string
    {
        return $this->errorCode;
    }

    /** The parsed JSON body (an array), the raw text when it is not JSON, or null. */
    public function getBody(): mixed
    {
        return $this->body;
    }

    /** @return array<string, string[]> the answer's headers */
    public function getHeaders(): array
    {
        return $this->headers;
    }
}
