<?php

declare(strict_types=1);

namespace Roamify\Tests;

use PHPUnit\Framework\TestCase;
use Roamify\Webhooks;

final class WebhooksTest extends TestCase
{
    private const SECRET = 'whsec_test';
    private const BODY = '{"event":"esim.status","iccid":"8988000000000000001"}';
    private const SIGNATURE = '5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973';

    public function testSharedTestVector(): void
    {
        self::assertSame('X-Roamify-Signature', Webhooks::WEBHOOK_SIGNATURE_HEADER);
        self::assertTrue(Webhooks::verifySignature(self::BODY, self::SIGNATURE, self::SECRET));
    }

    public function testUppercaseHexAndWhitespace(): void
    {
        self::assertTrue(Webhooks::verifySignature(self::BODY, strtoupper(self::SIGNATURE), self::SECRET));
        self::assertTrue(Webhooks::verifySignature(self::BODY, '  ' . self::SIGNATURE . "\n", self::SECRET));
    }

    public function testMismatches(): void
    {
        self::assertFalse(Webhooks::verifySignature(self::BODY, '0' . substr(self::SIGNATURE, 1), self::SECRET));
        self::assertFalse(Webhooks::verifySignature(str_replace('0001', '0002', self::BODY), self::SIGNATURE, self::SECRET));
        self::assertFalse(Webhooks::verifySignature(self::BODY . ' ', self::SIGNATURE, self::SECRET));
        self::assertFalse(Webhooks::verifySignature(self::BODY, self::SIGNATURE, 'whsec_other'));
    }

    public function testEmptyOrMissing(): void
    {
        self::assertFalse(Webhooks::verifySignature(self::BODY, '', self::SECRET));
        self::assertFalse(Webhooks::verifySignature(self::BODY, null, self::SECRET));
        self::assertFalse(Webhooks::verifySignature(self::BODY, self::SIGNATURE, ''));
        self::assertFalse(Webhooks::verifySignature(self::BODY, self::SIGNATURE, null));
    }
}
