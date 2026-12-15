import { describe, expect, it } from 'vitest';
import { RoamifyError } from '../src/index.js';
import { backoffDelay, parseRetryAfter } from '../src/transport.js';
import { client, fakeFetch, json } from './helpers.js';

const ok = () => json(200, { status: 'success', data: {} });
const order = { items: [{ packageId: 'esim-japan-7days-3gb-all', quantity: 1 }], referenceId: 'r-1' };

describe('retries', () => {
  it('retries a 429 on POST', async () => {
    const f = fakeFetch(json(429, { message: 'Too many requests' }, { 'retry-after': '0' }), ok());
    const res = await client(f.fetch, { maxRetries: 2 }).orders.create(order);
    expect(res.status).toBe('success');
    expect(f.calls.map((c) => c.method)).toEqual(['POST', 'POST']);
    expect(f.calls[1].body).toBe(f.calls[0].body);
  });

  it('retries a 503 on GET', async () => {
    const f = fakeFetch(json(503, { message: 'unavailable' }, { 'retry-after': '0' }), ok());
    const res = await client(f.fetch, { maxRetries: 2 }).balance.get();
    expect(res.status).toBe('success');
    expect(f.calls).toHaveLength(2);
  });

  it('retries a network error on GET (with backoff)', async () => {
    const f = fakeFetch(new TypeError('fetch failed'), ok());
    const res = await client(f.fetch, { maxRetries: 1 }).balance.get();
    expect(res.status).toBe('success');
    expect(f.calls).toHaveLength(2);
  });

  it('never retries a 503 or a network error on POST', async () => {
    const f = fakeFetch(json(503, { message: 'unavailable' }, { 'retry-after': '0' }), ok());
    const err = await client(f.fetch, { maxRetries: 3 }).orders.create(order).catch((e) => e);
    expect(err).toBeInstanceOf(RoamifyError);
    expect(err.status).toBe(503);
    expect(f.calls).toHaveLength(1);

    const g = fakeFetch(new TypeError('socket hang up'), ok());
    const err2 = await client(g.fetch, { maxRetries: 3 }).vouchers.revoke('v_1').catch((e) => e);
    expect(err2.status).toBeNull();
    expect(g.calls).toHaveLength(1);
  });

  it('honours Retry-After in seconds', async () => {
    const f = fakeFetch(json(429, { message: 'slow down' }, { 'retry-after': '1' }), ok());
    const started = Date.now();
    await client(f.fetch, { maxRetries: 1 }).balance.get();
    expect(Date.now() - started).toBeGreaterThanOrEqual(950);
    expect(f.calls).toHaveLength(2);
  });

  it('makes one attempt with maxRetries 0 (the default)', async () => {
    const f = fakeFetch(json(429, { message: 'slow down' }, { 'retry-after': '0' }), ok());
    const err = await client(f.fetch).balance.get().catch((e) => e);
    expect(err.status).toBe(429);
    expect(f.calls).toHaveLength(1);
  });

  it('stops after maxRetries and raises the last answer', async () => {
    const f = fakeFetch(json(503, { message: 'still down' }, { 'retry-after': '0' }));
    const err = await client(f.fetch, { maxRetries: 2 }).balance.get().catch((e) => e);
    expect(err.status).toBe(503);
    expect(err.message).toBe('still down');
    expect(f.calls).toHaveLength(3);
  });

  it('parses Retry-After as seconds or an HTTP date, capped at 30 s', () => {
    const now = Date.parse('2026-12-15T00:00:00Z');
    expect(parseRetryAfter('2', now)).toBe(2000);
    expect(parseRetryAfter('120', now)).toBe(30_000);
    expect(parseRetryAfter('Tue, 15 Dec 2026 00:00:05 GMT', now)).toBe(5000);
    expect(parseRetryAfter('Tue, 15 Dec 2026 01:00:00 GMT', now)).toBe(30_000);
    expect(parseRetryAfter('Mon, 14 Dec 2026 23:00:00 GMT', now)).toBe(0);
    expect(parseRetryAfter(null, now)).toBeNull();
    expect(parseRetryAfter('soon', now)).toBeNull();
  });

  it('backs off exponentially from 500 ms with full jitter, capped at 30 s', () => {
    expect(backoffDelay(0, () => 0.999)).toBe(499);
    expect(backoffDelay(1, () => 0.999)).toBe(999);
    expect(backoffDelay(3, () => 0.5)).toBe(2000);
    expect(backoffDelay(20, () => 0.999)).toBe(29_970);
    expect(backoffDelay(5, () => 0)).toBe(0);
  });
});
