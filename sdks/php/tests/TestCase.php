<?php

declare(strict_types=1);

namespace Roamify\Tests;

use GuzzleHttp\Handler\MockHandler;
use GuzzleHttp\HandlerStack;
use GuzzleHttp\Middleware;
use GuzzleHttp\Psr7\Response;
use Psr\Http\Message\RequestInterface;
use Roamify\Retry;
use Roamify\Roamify;

/** A Roamify client on a Guzzle MockHandler: no network, every request recorded. */
abstract class TestCase extends \PHPUnit\Framework\TestCase
{
    /** @var array<int, array{request: RequestInterface, options: array<string, mixed>}> */
    protected array $history = [];
    /** @var int[] */
    protected array $sleeps = [];
    protected MockHandler $mock;

    protected function setUp(): void
    {
        $this->history = [];
        $this->sleeps = [];
        Retry::$sleep = function (int $ms): void {
            $this->sleeps[] = $ms;
        };
    }

    protected function tearDown(): void
    {
        Retry::$sleep = null;
    }

    /**
     * @param array<int, mixed> $responses responses or exceptions, in order
     * @param array<string, mixed> $options
     */
    protected function client(array $responses = [], array $options = []): Roamify
    {
        $this->history = [];
        $this->mock = new MockHandler($responses);
        // History wraps the mock itself, inside the client's retry layer, so every attempt is recorded.
        $stack = HandlerStack::create(Middleware::history($this->history)($this->mock));
        return new Roamify(['apiKey' => 'test-key', 'handler' => $stack] + $options);
    }

    /** @param array<string, string> $headers */
    protected static function json(int $status, mixed $body, array $headers = []): Response
    {
        return new Response($status, ['Content-Type' => 'application/json'] + $headers, is_string($body) ? $body : json_encode($body));
    }

    protected function lastRequest(): RequestInterface
    {
        self::assertNotEmpty($this->history, 'no request was sent');
        return $this->history[array_key_last($this->history)]['request'];
    }
}
