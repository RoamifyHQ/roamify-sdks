<?php

declare(strict_types=1);

namespace Roamify\Tests;

use Roamify\Model\CreateEsimOrderRequest;
use Roamify\Model\EsimPackagesResponse;
use Roamify\Model\OrderItemInput;
use Roamify\Roamify;

final class ClientTest extends TestCase
{
    public function testProductionIsTheDefault(): void
    {
        self::assertSame('https://api.getroamify.com', (new Roamify('k'))->baseUrl);
        self::assertSame('https://api.getroamify.com', (new Roamify(['apiKey' => 'k', 'environment' => 'production']))->baseUrl);
    }

    public function testDevelopmentEnvironment(): void
    {
        self::assertSame('https://api-dev.getroamify.com', (new Roamify(['apiKey' => 'k', 'environment' => 'development']))->baseUrl);
    }

    public function testBaseUrlWinsOverEnvironment(): void
    {
        $roamify = new Roamify(['apiKey' => 'k', 'environment' => 'development', 'baseUrl' => 'http://localhost:4010/']);
        self::assertSame('http://localhost:4010', $roamify->baseUrl);
    }

    public function testUnknownEnvironmentIsRejected(): void
    {
        $this->expectException(\InvalidArgumentException::class);
        $this->expectExceptionMessage('sandbox');
        new Roamify(['apiKey' => 'k', 'environment' => 'sandbox']);
    }

    public function testUnknownOptionIsRejected(): void
    {
        $this->expectException(\InvalidArgumentException::class);
        new Roamify(['apiKey' => 'k', 'retries' => 3]);
    }

    public function testKeyComesFromTheEnvironmentOrFailsClearly(): void
    {
        $saved = getenv('ROAMIFY_API_KEY');
        try {
            putenv('ROAMIFY_API_KEY=from-env');
            $roamify = new Roamify(['handler' => \GuzzleHttp\HandlerStack::create(new \GuzzleHttp\Handler\MockHandler([self::json(200, ['status' => 'success'])]))]);
            self::assertSame('https://api.getroamify.com', $roamify->baseUrl);

            putenv('ROAMIFY_API_KEY');
            unset($_ENV['ROAMIFY_API_KEY'], $_SERVER['ROAMIFY_API_KEY']);
            try {
                new Roamify();
                self::fail('a missing key must fail');
            } catch (\InvalidArgumentException $error) {
                self::assertStringContainsString('ROAMIFY_API_KEY', $error->getMessage());
            }
        } finally {
            putenv($saved === false ? 'ROAMIFY_API_KEY' : "ROAMIFY_API_KEY={$saved}");
        }
    }

    public function testSendsBearerAuthAndUserAgent(): void
    {
        $roamify = $this->client([
            self::json(200, ['status' => 'success', 'data' => ['balance' => 10]]),
            self::json(200, ['status' => 'success', 'data' => '2026-12-15T09:30:00.000Z']),
        ]);
        $roamify->balance->get();
        self::assertSame('Bearer test-key', $this->lastRequest()->getHeaderLine('Authorization'));
        self::assertSame('roamify-php/0.2.0', $this->lastRequest()->getHeaderLine('User-Agent'));

        // Also on a public endpoint (the API ignores it there).
        $health = $roamify->health->check();
        self::assertSame('/api/health', $this->lastRequest()->getUri()->getPath());
        self::assertSame('Bearer test-key', $this->lastRequest()->getHeaderLine('Authorization'));
        self::assertSame('roamify-php/0.2.0', $this->lastRequest()->getHeaderLine('User-Agent'));
        self::assertSame('2026', $health->getData()->format('Y'));
    }

    public function testDecodesPackagesWithUnknownFields(): void
    {
        $roamify = $this->client([self::json(200, [
            'status' => 'success',
            'brandNewTopLevel' => 1,
            'data' => ['packages' => [[
                'countryName' => 'Japan', 'countryCode' => 'JP', 'region' => 'Asia', 'somethingNew' => ['x' => 1],
                'packages' => [[
                    'packageId' => 'esim-jp-1gb-7d', 'package' => 'Japan 1GB 7 days', 'price' => 4.5, 'dataAmount' => 1024,
                    'dataUnit' => 'MB', 'day' => 7, 'isUnlimited' => false, 'futureField' => true,
                ]],
            ]]],
            'pagination' => ['page' => 1, 'pageSize' => 50, 'totalItems' => 1, 'totalPages' => 1],
        ])]);
        $result = $roamify->esims->listPackages(['countryCode' => 'JP', 'pageSize' => 50, 'isUnlimited' => false, 'gbs' => 1.5]);

        self::assertInstanceOf(EsimPackagesResponse::class, $result);
        self::assertSame('success', $result->getStatus());
        self::assertSame('JP', $result->getData()->getPackages()[0]->getCountryCode());
        self::assertSame('esim-jp-1gb-7d', $result->getData()->getPackages()[0]->getPackages()[0]->getPackageId());
        self::assertSame(1, $result->getPagination()->getTotalItems());
        self::assertSame('/api/esim/packages', $this->lastRequest()->getUri()->getPath());
        self::assertSame('pageSize=50&countryCode=JP&gbs=1.5&isUnlimited=false', $this->lastRequest()->getUri()->getQuery());
    }

    public function testCreatesAnOrderFromTheModelAndReadsUsage(): void
    {
        $roamify = $this->client([
            self::json(200, ['status' => 'success', 'data' => ['id' => 'ord_1', 'referenceId' => 'my-ref-1', 'status' => 'COMPLETED', 'newThing' => [1, 2]]]),
            self::json(200, ['status' => 'success', 'data' => ['iccid' => '8988000000000000001', 'allowedData' => 1024, 'remainingData' => 512.5, 'mystery' => 'x']]),
        ]);
        $order = $roamify->orders->create(new CreateEsimOrderRequest([
            'referenceId' => 'my-ref-1',
            'items' => [new OrderItemInput(['packageId' => 'esim-jp-1gb-7d', 'quantity' => 1])],
        ]));
        self::assertSame('ord_1', $order->getData()->getId());
        $request = $this->lastRequest();
        self::assertSame('POST', $request->getMethod());
        self::assertSame('/api/esim/order', $request->getUri()->getPath());
        self::assertSame('application/json', $request->getHeaderLine('Content-Type'));
        self::assertSame(
            ['items' => [['packageId' => 'esim-jp-1gb-7d', 'quantity' => 1]], 'referenceId' => 'my-ref-1'],
            json_decode((string) $request->getBody(), true)
        );

        $usage = $roamify->esims->getUsage(['iccid' => '8988000000000000001']);
        self::assertSame('8988000000000000001', $usage->getData()->getIccid());
        self::assertSame('iccid=8988000000000000001', $this->lastRequest()->getUri()->getQuery());
    }

    public function testArrayBodiesAreSentAsTheyAre(): void
    {
        $roamify = $this->client([self::json(200, ['status' => 'success', 'data' => ['id' => 'ord_2']])]);
        $roamify->orders->create([
            'items' => [['packageId' => 'esim-jp-1gb-7d', 'quantity' => 1]],
            'referenceId' => 'my-ref-2',
            'notInTheModelYet' => true,
        ]);
        self::assertSame(
            ['items' => [['packageId' => 'esim-jp-1gb-7d', 'quantity' => 1]], 'referenceId' => 'my-ref-2', 'notInTheModelYet' => true],
            json_decode((string) $this->lastRequest()->getBody(), true)
        );
        self::assertSame('application/json', $this->lastRequest()->getHeaderLine('Content-Type'));
    }

    public function testProvisionAndListReturnDataAsPlainJson(): void
    {
        $roamify = $this->client([
            self::json(200, ['status' => 'success', 'data' => [['esimId' => 'e1', 'iccid' => '8988']]]),
            self::json(200, ['status' => 'success', 'data' => ['esims' => [['esimId' => 'e2']]]]),
        ]);
        $provisioned = $roamify->esims->provision(['referenceId' => 'my-ref-1']);
        self::assertSame([['esimId' => 'e1', 'iccid' => '8988']], $provisioned->getData());
        $listed = $roamify->esims->list(['referenceId' => 'my-ref-1']);
        self::assertSame(['esims' => [['esimId' => 'e2']]], $listed->getData());
    }

    public function testTimeouts(): void
    {
        $roamify = $this->client([self::json(200, ['status' => 'success']), self::json(200, ['status' => 'success'])], ['timeout' => 5]);
        $roamify->balance->get();
        self::assertSame(5.0, $this->history[0]['options']['timeout']);
        $roamify->balance->get(['timeout' => 1.5]);
        self::assertSame(1.5, $this->history[1]['options']['timeout']);

        $default = $this->client([self::json(200, ['status' => 'success'])]);
        $default->balance->get();
        self::assertSame(60.0, $this->history[0]['options']['timeout']);
    }

    public function testUnknownQueryParameterIsRejected(): void
    {
        $roamify = $this->client();
        $this->expectException(\InvalidArgumentException::class);
        $this->expectExceptionMessage('countrycode');
        $roamify->esims->listPackages(['countrycode' => 'JP']);
    }
}
