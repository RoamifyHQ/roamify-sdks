import { createHmac, timingSafeEqual } from 'node:crypto';

/** Header that carries the webhook signature. */
export const WEBHOOK_SIGNATURE_HEADER = 'X-Roamify-Signature';

/** Webhook helpers. */
export class Webhooks {
  /** Header that carries the webhook signature: `X-Roamify-Signature`. */
  static readonly SIGNATURE_HEADER = WEBHOOK_SIGNATURE_HEADER;

  /**
   * Checks the `X-Roamify-Signature` header of a webhook: the hex HMAC-SHA256 of the raw request body, keyed
   * with your webhook secret. Pass the body exactly as received (before any JSON parsing). The comparison is
   * constant-time; hex case and surrounding whitespace are ignored. An empty or missing signature or secret
   * returns `false`.
   */
  static verifySignature(
    rawBody: string | Uint8Array,
    signature: string | null | undefined,
    secret: string | null | undefined,
  ): boolean {
    if (typeof signature !== 'string' || typeof secret !== 'string' || secret === '') return false;
    const given = signature.trim().toLowerCase();
    if (given === '' || !/^[0-9a-f]+$/.test(given)) return false;
    const expected = createHmac('sha256', secret)
      .update(typeof rawBody === 'string' ? Buffer.from(rawBody, 'utf8') : rawBody)
      .digest('hex');
    const a = Buffer.from(given, 'utf8');
    const b = Buffer.from(expected, 'utf8');
    return a.length === b.length && timingSafeEqual(a, b);
  }
}
