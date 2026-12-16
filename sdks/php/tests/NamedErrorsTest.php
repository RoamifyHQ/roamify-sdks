<?php

declare(strict_types=1);

namespace Roamify\Tests;

use GuzzleHttp\Exception\ConnectException;
use GuzzleHttp\Psr7\Request;
use PHPUnit\Framework\Attributes\DataProvider;
use Roamify\ApiConnectionException;
use Roamify\ApiTimeoutException;
use Roamify\AuthenticationException;
use Roamify\BadRequestException;
use Roamify\ConflictException;
use Roamify\InternalServerException;
use Roamify\NotFoundException;
use Roamify\PermissionDeniedException;
use Roamify\RateLimitException;
use Roamify\Roamify;
use Roamify\RoamifyException;
use Roamify\UnprocessableEntityException;

final class NamedErrorsTest extends TestCase
{
    private const NAMED = [
        BadRequestException::class,
        AuthenticationException::class,
        PermissionDeniedException::class,
        NotFoundException::class,
        ConflictException::class,
        UnprocessableEntityException::class,
        RateLimitException::class,
        InternalServerException::class,
        ApiConnectionException::class,
        ApiTimeoutException::class,
    ];

    private function catch(callable $call): RoamifyException
    {
        try {
            $call();
        } catch (RoamifyException $error) {
            return $error;
        }
        self::fail('expected a RoamifyException');
    }

    /** @return array<string, array{int, array<string, mixed>, class-string<RoamifyException>}> */
    public static function rows(): array
    {
        return [
            'status 400' => [400, ['error' => '"pageSize" must be less than or equal to 250'], BadRequestException::class],
            'status 401' => [401, ['message' => 'Unauthorized', 'status' => 'failed'], AuthenticationException::class],
            'status 403' => [403, ['message' => 'Forbidden', 'status' => 'failed'], PermissionDeniedException::class],
            'status 404' => [404, ['message' => 'eSIM not found', 'status' => 'failed'], NotFoundException::class],
            '404 api key not found (message)' => [404, ['message' => 'API key not found', 'status' => 'failed'], AuthenticationException::class],
            '404 api key not found (message, any case)' => [404, ['message' => 'Error: API KEY NOT FOUND.', 'status' => 'failed'], AuthenticationException::class],
            '404 api key not found (code)' => [404, ['message' => 'Unknown token', 'status' => 'failed', 'code' => 'API_KEY_NOT_FOUND'], AuthenticationException::class],
            'status 409' => [409, ['message' => 'referenceId already used', 'status' => 'failed'], ConflictException::class],
            'status 422' => [422, ['message' => 'This eSIM can no longer be refunded', 'status' => 'failed', 'code' => 'REFUND_NOT_ELIGIBLE'], UnprocessableEntityException::class],
            'status 429' => [429, ['message' => 'Too many requests', 'status' => 'failed'], RateLimitException::class],
            'status 500' => [500, ['error' => 'Internal error'], InternalServerException::class],
            'status 502' => [502, ['message' => 'Bad gateway'], InternalServerException::class],
            'status 503' => [503, ['message' => 'Unavailable'], InternalServerException::class],
            '418 (unlisted)' => [418, ['message' => "I'm a teapot"], RoamifyException::class],
            '405 (unlisted)' => [405, ['message' => 'Method not allowed'], RoamifyException::class],
        ];
    }

    /**
     * @param array<string, mixed> $body
     * @param class-string<RoamifyException> $expected
     */
    #[DataProvider('rows')]
    public function testStatusPicksTheNamedError(int $status, array $body, string $expected): void
    {
        $roamify = $this->client([self::json($status, $body, ['X-Request-Id' => 'req_1'])]);
        $error = $this->catch(fn () => $roamify->balance->get());

        self::assertSame($expected, get_class($error));
        self::assertInstanceOf(RoamifyException::class, $error);
        self::assertSame($status, $error->getStatus());
        self::assertSame($status, $error->getCode());
        self::assertSame($body['message'] ?? $body['error'], $error->getMessage());
        self::assertSame($body['code'] ?? null, $error->getErrorCode());
        self::assertSame($body, $error->getBody());
        self::assertSame(['req_1'], $error->getHeaders()['X-Request-Id']);
    }

    public function testEveryNamedErrorIsTheBaseError(): void
    {
        foreach (self::NAMED as $class) {
            self::assertTrue(is_subclass_of($class, RoamifyException::class), "{$class} extends RoamifyException");
            self::assertSame('Roamify', (new \ReflectionClass($class))->getNamespaceName());
            $error = new $class('m', 404, 'C', ['x' => 1], ['H' => ['v']]);
            self::assertSame(404, $error->getStatus());
            self::assertSame('C', $error->getErrorCode());
            self::assertSame(['x' => 1], $error->getBody());
            self::assertSame(['H' => ['v']], $error->getHeaders());
        }
        self::assertTrue(is_subclass_of(ApiTimeoutException::class, ApiConnectionException::class));
    }

    public function testForStatusWithoutAnAnswerIsAConnectionError(): void
    {
        self::assertSame(ApiConnectionException::class, get_class(RoamifyException::forStatus(null, 'no answer')));
        self::assertSame(ApiConnectionException::class, get_class(RoamifyException::forStatus(0, 'no answer')));
        self::assertSame(RoamifyException::class, get_class(RoamifyException::forStatus(200, 'unreadable')));
    }

    public function testNetworkErrorIsAConnectionError(): void
    {
        $cause = new ConnectException('Connection refused', new Request('GET', 'https://example.invalid/api/balance'));
        $roamify = $this->client([$cause]);
        $error = $this->catch(fn () => $roamify->balance->get());

        self::assertSame(ApiConnectionException::class, get_class($error));
        self::assertNull($error->getStatus());
        self::assertSame(0, $error->getCode());
        self::assertSame($cause, $error->getPrevious());
        self::assertStringStartsWith('Network error', $error->getMessage());
    }

    public function testCurlTimeoutIsATimeoutError(): void
    {
        $cause = new ConnectException(
            'cURL error 28: Operation timed out after 300 milliseconds with 0 bytes received',
            new Request('GET', 'https://example.invalid/api/balance'),
            null,
            ['errno' => 28],
        );
        $roamify = $this->client([$cause]);
        $error = $this->catch(fn () => $roamify->balance->get());

        self::assertInstanceOf(ApiTimeoutException::class, $error);
        self::assertInstanceOf(ApiConnectionException::class, $error);
        self::assertNull($error->getStatus());
        self::assertSame($cause, $error->getPrevious());
    }

    public function testRealTimeoutAgainstALocalSocket(): void
    {
        // A local socket that accepts the connection (backlog) but never answers.
        $server = stream_socket_server('tcp://127.0.0.1:0', $errno, $errstr);
        self::assertNotFalse($server, $errstr);
        try {
            $address = stream_socket_get_name($server, false);
            $roamify = new Roamify(['apiKey' => 'k', 'baseUrl' => "http://{$address}", 'timeout' => 0.3]);
            $error = $this->catch(fn () => $roamify->balance->get());

            self::assertInstanceOf(ApiTimeoutException::class, $error);
            self::assertInstanceOf(ApiConnectionException::class, $error);
            self::assertNull($error->getStatus());
            self::assertNotNull($error->getPrevious());
        } finally {
            fclose($server);
        }
    }

    public function testRealConnectionRefusedIsNotATimeout(): void
    {
        $server = stream_socket_server('tcp://127.0.0.1:0', $errno, $errstr);
        self::assertNotFalse($server, $errstr);
        $address = stream_socket_get_name($server, false);
        fclose($server);

        $roamify = new Roamify(['apiKey' => 'k', 'baseUrl' => "http://{$address}", 'timeout' => 5]);
        $error = $this->catch(fn () => $roamify->balance->get());

        self::assertSame(ApiConnectionException::class, get_class($error));
        self::assertNull($error->getStatus());
    }
}
