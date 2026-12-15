import { describe, expect, it } from 'vitest';
import { RoamifyError } from '../src/index.js';
import { client, fakeFetch, json } from './helpers.js';

async function failure(p: Promise<unknown>): Promise<RoamifyError> {
  const err = await p.then(
    () => {
      throw new Error('expected the call to fail');
    },
    (e) => e,
  );
  expect(err).toBeInstanceOf(RoamifyError);
  expect(err).toBeInstanceOf(Error);
  return err as RoamifyError;
}

describe('errors', () => {
  it('maps {message, status: "failed"}', async () => {
    const body = { message: 'Insufficient balance', status: 'failed' };
    const f = fakeFetch(json(409, body, { 'x-request-id': 'req_1' }));
    const err = await failure(client(f.fetch).orders.create({ items: [{ packageId: 'p', quantity: 1 }] }));
    expect(err.status).toBe(409);
    expect(err.message).toBe('Insufficient balance');
    expect(err.code).toBeNull();
    expect(err.body).toEqual(body);
    expect(err.headers?.['x-request-id']).toBe('req_1');
    expect(err.name).toBe('RoamifyError');
  });

  it('maps the refund form {message, status, code, ...}', async () => {
    const body = {
      message: 'This eSIM is not eligible for a refund',
      status: 'failed',
      code: 'REFUND_NOT_ELIGIBLE',
      reasons: [{ code: 'ESIM_ALREADY_USED', message: 'Data was used' }],
    };
    const f = fakeFetch(json(422, body));
    const err = await failure(client(f.fetch).refunds.create({ esimId: 'esim_1', reason: 'OTHER', notes: 'n' } as never));
    expect(err.status).toBe(422);
    expect(err.code).toBe('REFUND_NOT_ELIGIBLE');
    expect(err.message).toBe('This eSIM is not eligible for a refund');
    expect((err.body as any).reasons[0].code).toBe('ESIM_ALREADY_USED');
  });

  it('maps the validation form {error}', async () => {
    const f = fakeFetch(json(400, { error: '"packageId" is required' }));
    const err = await failure(client(f.fetch).orders.create({ items: [] }));
    expect(err.status).toBe(400);
    expect(err.message).toBe('"packageId" is required');
    expect(err.code).toBeNull();
  });

  it('maps an unknown access token (404 "API key not found")', async () => {
    const f = fakeFetch(json(404, { message: 'API key not found', status: 'failed' }));
    const err = await failure(client(f.fetch).balance.get());
    expect(err.status).toBe(404);
    expect(err.message).toBe('API key not found');
  });

  it('keeps the recovery object of the instant order 400', async () => {
    const body = {
      message: 'Package needs a start date',
      status: 'failed',
      recovery: { orderId: 'ord_1', referenceId: 'r-1', hint: 'POST /api/esim/apply with startDate' },
    };
    const f = fakeFetch(json(400, body));
    const err = await failure(client(f.fetch).orders.createInstant({ items: [{ packageId: 'p', quantity: 1 }] }));
    expect((err.body as any).recovery.orderId).toBe('ord_1');
  });

  it('falls back to the HTTP reason for a non-JSON body', async () => {
    const f = fakeFetch(new Response('<html>Bad gateway</html>', { status: 502, statusText: 'Bad Gateway' }));
    const err = await failure(client(f.fetch).balance.get());
    expect(err.status).toBe(502);
    expect(err.message).toBe('Bad Gateway');
    expect(err.body).toBe('<html>Bad gateway</html>');
  });

  it('maps a network error with the original error as cause', async () => {
    const boom = new TypeError('fetch failed');
    const f = fakeFetch(boom);
    const err = await failure(client(f.fetch).balance.get());
    expect(err.status).toBeNull();
    expect(err.code).toBeNull();
    expect(err.cause).toBe(boom);
    expect(err.message).toContain('fetch failed');
  });
});
