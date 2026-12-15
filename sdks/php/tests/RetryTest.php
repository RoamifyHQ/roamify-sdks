<?php

declare(strict_types=1);

namespace Roamify\Tests;

use GuzzleHttp\Exception\ConnectException;
use GuzzleHttp\Psr7\Request;
use Roamify\Retry;
use Roamify\RoamifyException;

final class RetryTest extends TestCase
{
    /** @return array<string, mixed> */
    private static function order(): array
    {
        return ['referenceId' => 'r1', 'items' => [['packageId' => 'p', 'quantity' => 1]]];
    }

    public function testRetries429ThenSucceedsOnPost(): void
    {
        $roamify = $this->client([
            self::json(429, ['message' => 'Too many requests', 'status' => 'failed']),
            self::json(200, ['status' => 'success', 'data' => ['id' => 'ord_1']]),
        ], ['maxRetries' => 2]);
        self::assertSame('ord_1', $roamify->orders->create(self::order())->getData()->getId());
        self::assertCount(2, $this->history);
        self::assertSame('POST', $this->history[1]['request']->getMethod());
        self::assertSame((string) $this->history[0]['request']->getBody(), (string) $this->history[1]['request']->getBody());
        self::assertSame(json_encode(self::order()), (string) $this->history[1]['request']->getBody());
    }

    public function testRetries503ThenSucceedsOnGet(): void
    {
        $roamify = $this->client([
            self::json(503, ['error' => 'unavailable']),
            self::json(200, ['status' => 'success', 'data' => ['balance' => 12.5]]),
        ], ['maxRetries' => 2]);
        self::assertSame('success', $roamify->balance->get()->getStatus());
        self::assertCount(2, $this->history);
        self::assertCount(1, $this->sleeps);
        self::assertGreaterThanOrEqual(0, $this->sleeps[0]);
        self::assertLessThanOrEqual(500, $this->sleeps[0]);
    }

    public function testNeverRetries503OnPost(): void
    {
        $roamify = $this->client([self::json(503, ['error' => 'unavailable']), self::json(200, ['status' => 'success'])], ['maxRetries' => 3]);
        try {
            $roamify->orders->create(self::order());
            self::fail('expected a RoamifyException');
        } catch (RoamifyException $error) {
            self::assertSame(503, $error->getStatus());
        }
        self::assertCount(1, $this->history);
    }

    public function testHonoursRetryAfterSecondsAndCapsIt(): void
    {
        $roamify = $this->client([
            self::json(429, '{}', ['Retry-After' => '2']),
            self::json(429, '{}', ['Retry-After' => '120']),
            self::json(200, ['status' => 'success']),
        ], ['maxRetries' => 2]);
        $roamify->balance->get();
        self::assertSame([2000, 30000], $this->sleeps);
    }

    public function testHonoursRetryAfterDate(): void
    {
        $in10s = gmdate('D, d M Y H:i:s \G\M\T', time() + 10);
        $ms = Retry::delayMs(0, $in10s);
        self::assertGreaterThan(8000, $ms);
        self::assertLessThanOrEqual(10000, $ms);
        self::assertSame(0, Retry::delayMs(0, 'Wed, 21 Oct 2015 07:28:00 GMT'));
        self::assertNull(Retry::retryAfterMs('soon'));
        for ($attempt = 0; $attempt < 20; $attempt++) {
            $delay = Retry::delayMs($attempt, null);
            self::assertGreaterThanOrEqual(0, $delay);
            self::assertLessThanOrEqual(min(30000, 500 * 2 ** $attempt), $delay);
        }
    }

    public function testZeroRetriesMeansOneAttempt(): void
    {
        $roamify = $this->client([self::json(429, ['message' => 'slow down', 'status' => 'failed']), self::json(200, ['status' => 'success'])]);
        try {
            $roamify->balance->get();
            self::fail('expected a RoamifyException');
        } catch (RoamifyException $error) {
            self::assertSame(429, $error->getStatus());
        }
        self::assertCount(1, $this->history);
        self::assertSame([], $this->sleeps);
    }

    public function testStopsAfterMaxRetries(): void
    {
        $roamify = $this->client(array_fill(0, 4, self::json(500, ['error' => 'boom'])), ['maxRetries' => 2]);
        try {
            $roamify->balance->get();
            self::fail('expected a RoamifyException');
        } catch (RoamifyException $error) {
            self::assertSame(500, $error->getStatus());
            self::assertSame('boom', $error->getMessage());
        }
        self::assertCount(3, $this->history);
    }

    public function testNetworkErrorsAreRetriedOnGetOnly(): void
    {
        $refused = fn (string $method) => new ConnectException('Connection refused', new Request($method, 'https://example.invalid/'));
        $roamify = $this->client([$refused('GET'), self::json(200, ['status' => 'success'])], ['maxRetries' => 2]);
        self::assertSame('success', $roamify->balance->get()->getStatus());
        self::assertCount(2, $this->history);

        $roamify = $this->client([$refused('POST'), self::json(200, ['status' => 'success'])], ['maxRetries' => 2]);
        try {
            $roamify->orders->create(self::order());
            self::fail('expected a RoamifyException');
        } catch (RoamifyException $error) {
            self::assertNull($error->getStatus());
        }
        self::assertCount(1, $this->mock);
    }
}
