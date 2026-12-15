<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/**
 * Verifies the X-Roamify-Signature header of a webhook: the hex HMAC-SHA256 of the raw request body, keyed with the
 * webhook secret.
 */
final class Webhooks
{
    public const WEBHOOK_SIGNATURE_HEADER = 'X-Roamify-Signature';

    /**
     * @param string $rawBody the request body exactly as received (not re-encoded JSON)
     * @param string|null $signature the X-Roamify-Signature header
     * @param string|null $secret your webhook secret
     * @return bool true when the signature matches; false when it does not or when the signature or secret is empty
     */
    public static function verifySignature(string $rawBody, ?string $signature, ?string $secret): bool
    {
        $signature = strtolower(trim((string) $signature));
        if ($signature === '' || $secret === null || $secret === '') {
            return false;
        }
        return hash_equals(hash_hmac('sha256', $rawBody, $secret), $signature);
    }
}
