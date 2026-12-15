import { describe, expect, it } from 'vitest';
import { WEBHOOK_SIGNATURE_HEADER, Webhooks } from '../src/index.js';

// Shared test vector (AGENTS.md): every Roamify SDK checks the same one.
const SECRET = 'whsec_test';
const BODY = '{"event":"esim.status","iccid":"8988000000000000001"}';
const SIGNATURE = '5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973';

describe('Webhooks.verifySignature', () => {
  it('names the header', () => {
    expect(WEBHOOK_SIGNATURE_HEADER).toBe('X-Roamify-Signature');
    expect(Webhooks.SIGNATURE_HEADER).toBe('X-Roamify-Signature');
  });

  it('accepts the shared test vector (string and bytes)', () => {
    expect(Webhooks.verifySignature(BODY, SIGNATURE, SECRET)).toBe(true);
    expect(Webhooks.verifySignature(new TextEncoder().encode(BODY), SIGNATURE, SECRET)).toBe(true);
    expect(Webhooks.verifySignature(Buffer.from(BODY), SIGNATURE, SECRET)).toBe(true);
  });

  it('accepts uppercase hex and surrounding whitespace', () => {
    expect(Webhooks.verifySignature(BODY, SIGNATURE.toUpperCase(), SECRET)).toBe(true);
    expect(Webhooks.verifySignature(BODY, `  ${SIGNATURE}\n`, SECRET)).toBe(true);
  });

  it('rejects a mismatch, a wrong secret and a one-byte body change', () => {
    expect(Webhooks.verifySignature(BODY, '0'.repeat(64), SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, SIGNATURE, 'whsec_other')).toBe(false);
    expect(Webhooks.verifySignature(BODY.replace('0001', '0002'), SIGNATURE, SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY + ' ', SIGNATURE, SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, SIGNATURE.slice(0, 63), SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, 'zz' + SIGNATURE.slice(2), SECRET)).toBe(false);
  });

  it('returns false for an empty or missing signature or secret', () => {
    expect(Webhooks.verifySignature(BODY, '', SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, '   ', SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, null, SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, undefined, SECRET)).toBe(false);
    expect(Webhooks.verifySignature(BODY, SIGNATURE, '')).toBe(false);
    expect(Webhooks.verifySignature(BODY, SIGNATURE, null)).toBe(false);
  });
});
