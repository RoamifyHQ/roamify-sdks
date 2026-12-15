<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

use GuzzleHttp\Exception\TransferException;
use GuzzleHttp\Promise\Create;
use GuzzleHttp\Promise\PromiseInterface;
use Psr\Http\Message\RequestInterface;
use Psr\Http\Message\ResponseInterface;

/**
 * Opt-in retries (the client's maxRetries option), as a Guzzle middleware.
 *
 * - 429 is retried for every method: the API rejects it before the endpoint runs.
 * - Network errors and 500, 502, 503, 504 are retried only for GET. A POST or PUT is never repeated after a 5xx or a
 *   network error, because the first attempt may have created an order, a voucher batch or a policy.
 * - Backoff: 500 ms doubled per attempt, full jitter, at most 30 s. A Retry-After header (seconds or an HTTP date) wins,
 *   also capped at 30 s.
 */
final class Retry
{
    public const BASE_DELAY_MS = 500;
    public const MAX_DELAY_MS = 30000;
    private const GET_STATUSES = [500, 502, 503, 504];

    /**
     * @internal Replaced in tests. Called with the delay in milliseconds.
     * @var (callable(int): void)|null
     */
    public static $sleep = null;

    public static function middleware(int $maxRetries): callable
    {
        return static function (callable $handler) use ($maxRetries): callable {
            return static function (RequestInterface $request, array $options) use ($handler, $maxRetries): PromiseInterface {
                $attempt = 0;
                $send = static function () use (&$send, &$attempt, $handler, $request, $options, $maxRetries): PromiseInterface {
                    $body = $request->getBody();
                    if ($attempt > 0 && $body->isSeekable()) {
                        $body->rewind();
                    }
                    return $handler($request, $options)->then(
                        static function (ResponseInterface $response) use (&$send, &$attempt, $request, $maxRetries) {
                            if ($attempt >= $maxRetries || !self::retriesStatus($request->getMethod(), $response->getStatusCode())) {
                                return $response;
                            }
                            self::pause(self::delayMs($attempt, $response->getHeaderLine('Retry-After')));
                            $attempt++;
                            return $send();
                        },
                        static function ($reason) use (&$send, &$attempt, $request, $maxRetries) {
                            $noAnswer = $reason instanceof TransferException
                                && !(method_exists($reason, 'getResponse') && $reason->getResponse() !== null);
                            if ($attempt >= $maxRetries || !$noAnswer || strtoupper($request->getMethod()) !== 'GET') {
                                return Create::rejectionFor($reason);
                            }
                            self::pause(self::delayMs($attempt, null));
                            $attempt++;
                            return $send();
                        }
                    );
                };
                return $send();
            };
        };
    }

    /** Whether an answer with this status is retried for this method. */
    public static function retriesStatus(string $method, int $status): bool
    {
        return $status === 429 || (strtoupper($method) === 'GET' && in_array($status, self::GET_STATUSES, true));
    }

    /** Milliseconds to wait before retry number $attempt + 1. */
    public static function delayMs(int $attempt, ?string $retryAfter): int
    {
        $fromHeader = self::retryAfterMs($retryAfter);
        if ($fromHeader !== null) {
            return min($fromHeader, self::MAX_DELAY_MS);
        }
        $ceiling = (int) min(self::MAX_DELAY_MS, self::BASE_DELAY_MS * (2 ** min($attempt, 16)));
        return random_int(0, $ceiling);
    }

    /** A Retry-After value (seconds or an HTTP date) in milliseconds, or null when absent or unreadable. */
    public static function retryAfterMs(?string $value): ?int
    {
        $value = trim((string) $value);
        if ($value === '') {
            return null;
        }
        if (is_numeric($value)) {
            return max(0, (int) round((float) $value * 1000));
        }
        $time = strtotime($value);
        return $time === false ? null : max(0, ($time - time()) * 1000);
    }

    private static function pause(int $ms): void
    {
        if (self::$sleep !== null) {
            (self::$sleep)($ms);
        } elseif ($ms > 0) {
            usleep($ms * 1000);
        }
    }
}
