<?php

declare(strict_types=1);

namespace Roamify\Tests;

use GuzzleHttp\Exception\ConnectException;
use GuzzleHttp\Psr7\Request;
use GuzzleHttp\Psr7\Response;
use Roamify\RoamifyException;

final class ErrorsTest extends TestCase
{
    private function catch(callable $call): RoamifyException
    {
        try {
            $call();
        } catch (RoamifyException $error) {
            return $error;
        }
        self::fail('expected a RoamifyException');
    }

    public function testMessageAndStatusForm(): void
    {
        $roamify = $this->client([self::json(404, ['message' => 'API key not found', 'status' => 'failed'], ['X-Request-Id' => 'req_1'])]);
        $error = $this->catch(fn () => $roamify->balance->get());
        self::assertSame(404, $error->getStatus());
        self::assertSame(404, $error->getCode());
        self::assertSame('API key not found', $error->getMessage());
        self::assertNull($error->getErrorCode());
        self::assertSame(['message' => 'API key not found', 'status' => 'failed'], $error->getBody());
        self::assertSame(['req_1'], $error->getHeaders()['X-Request-Id']);
    }

    public function testRefundFormCarriesACode(): void
    {
        $roamify = $this->client([self::json(422, [
            'message' => 'This eSIM can no longer be refunded', 'status' => 'failed', 'code' => 'REFUND_NOT_ELIGIBLE', 'issues' => [],
        ])]);
        $error = $this->catch(fn () => $roamify->refunds->create(['productType' => 'esim', 'iccid' => '8988', 'reason' => 'NO_CONNECTIVITY']));
        self::assertSame(422, $error->getStatus());
        self::assertSame('REFUND_NOT_ELIGIBLE', $error->getErrorCode());
        self::assertSame('This eSIM can no longer be refunded', $error->getMessage());
    }

    public function testErrorForm(): void
    {
        $roamify = $this->client([self::json(400, ['error' => '"pageSize" must be less than or equal to 250'])]);
        $error = $this->catch(fn () => $roamify->esims->listPackages(['page' => 1]));
        self::assertSame(400, $error->getStatus());
        self::assertSame('"pageSize" must be less than or equal to 250', $error->getMessage());
        self::assertNull($error->getErrorCode());
    }

    public function testInstantOrderRecoveryIsInTheBody(): void
    {
        $roamify = $this->client([self::json(400, [
            'message' => 'Package requires a travel date', 'status' => 'failed',
            'recovery' => ['orderId' => 'ord_9', 'referenceId' => 'r9', 'hint' => 'POST /api/esim/apply'],
        ])]);
        $error = $this->catch(fn () => $roamify->orders->createInstant(['items' => [['packageId' => 'p', 'quantity' => 1]]]));
        self::assertSame('ord_9', $error->getBody()['recovery']['orderId']);
    }

    public function testNonJsonBodyFallsBackToTheReason(): void
    {
        $roamify = $this->client([new Response(502, ['Content-Type' => 'text/html'], '<html>bad gateway</html>')]);
        $error = $this->catch(fn () => $roamify->balance->get());
        self::assertSame(502, $error->getStatus());
        self::assertSame('Bad Gateway', $error->getMessage());
        self::assertSame('<html>bad gateway</html>', $error->getBody());
    }

    public function testNetworkError(): void
    {
        $cause = new ConnectException('Connection refused', new Request('GET', 'https://example.invalid/api/balance'));
        $roamify = $this->client([$cause]);
        $error = $this->catch(fn () => $roamify->balance->get());
        self::assertNull($error->getStatus());
        self::assertSame(0, $error->getCode());
        self::assertSame($cause, $error->getPrevious());
        self::assertStringStartsWith('Network error', $error->getMessage());
        self::assertNull($error->getBody());
    }
}
