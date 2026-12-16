import { afterEach, describe, expect, it } from 'vitest';
import { APIConnectionError, APITimeoutError, ENVIRONMENTS, Roamify, RoamifyError, VERSION } from '../src/index.js';
import { client, fakeFetch, json } from './helpers.js';

const savedKey = process.env.ROAMIFY_API_KEY;
afterEach(() => {
  if (savedKey === undefined) delete process.env.ROAMIFY_API_KEY;
  else process.env.ROAMIFY_API_KEY = savedKey;
});

describe('environments', () => {
  it('defaults to production', async () => {
    const f = fakeFetch(json(200, { status: 'success' }));
    const c = client(f.fetch);
    expect(c.baseUrl).toBe('https://api.getroamify.com');
    await c.balance.get();
    expect(f.calls[0].url).toBe('https://api.getroamify.com/api/balance');
  });

  it('selects production and development', async () => {
    expect(ENVIRONMENTS).toEqual({
      production: 'https://api.getroamify.com',
      development: 'https://api-dev.getroamify.com',
    });
    const f = fakeFetch(json(200, { status: 'success' }));
    await client(f.fetch, { environment: 'production' }).balance.get();
    await client(f.fetch, { environment: 'development' }).balance.get();
    expect(f.calls.map((c) => c.url)).toEqual([
      'https://api.getroamify.com/api/balance',
      'https://api-dev.getroamify.com/api/balance',
    ]);
  });

  it('lets baseUrl win over environment', async () => {
    const f = fakeFetch(json(200, { status: 'success' }));
    const c = client(f.fetch, { environment: 'development', baseUrl: 'http://localhost:4010/' });
    await c.balance.get();
    expect(f.calls[0].url).toBe('http://localhost:4010/api/balance');
  });

  it('rejects an unknown environment', () => {
    expect(() => client(fakeFetch().fetch, { environment: 'staging' as never })).toThrow(/unknown environment/);
  });
});

describe('api key', () => {
  it('reads ROAMIFY_API_KEY when no apiKey is passed', async () => {
    process.env.ROAMIFY_API_KEY = 'env_key';
    const f = fakeFetch(json(200, { status: 'success' }));
    await new Roamify({ fetch: f.fetch }).balance.get();
    expect(f.calls[0].headers.authorization).toBe('Bearer env_key');
  });

  it('fails clearly without a key', () => {
    delete process.env.ROAMIFY_API_KEY;
    expect(() => new Roamify({ fetch: fakeFetch().fetch })).toThrow(/ROAMIFY_API_KEY/);
  });
});

describe('headers', () => {
  it('sends bearer auth and the User-Agent on authenticated calls', async () => {
    const f = fakeFetch(json(200, { status: 'success' }));
    await client(f.fetch).balance.get();
    expect(f.calls[0].headers.authorization).toBe('Bearer test_key');
    expect(f.calls[0].headers['user-agent']).toBe(`roamify-typescript/${VERSION}`);
    expect(VERSION).toBe('0.1.0');
  });

  it('sends bearer auth on the public endpoints too', async () => {
    const f = fakeFetch(json(200, { status: 'success' }));
    const c = client(f.fetch);
    await c.health.check();
    await c.esims.listCountries();
    await c.insurance.listCountries();
    for (const call of f.calls) {
      expect(call.headers.authorization).toBe('Bearer test_key');
      expect(call.headers['user-agent']).toBe('roamify-typescript/0.1.0');
    }
  });

  it('sends a JSON body with its content type', async () => {
    const f = fakeFetch(json(200, { status: 'success' }));
    await client(f.fetch).orders.create({ items: [{ packageId: 'esim-jp-1gb', quantity: 1 }], referenceId: 'r-1' });
    expect(f.calls[0].method).toBe('POST');
    expect(f.calls[0].headers['content-type']).toBe('application/json');
    expect(JSON.parse(f.calls[0].body!)).toEqual({ items: [{ packageId: 'esim-jp-1gb', quantity: 1 }], referenceId: 'r-1' });
  });
});

describe('timeout', () => {
  it('aborts a call that takes longer than the per-call timeout', async () => {
    const slow = (async (_url: string, init: RequestInit) =>
      new Promise<Response>((_resolve, reject) => {
        init.signal?.addEventListener('abort', () => reject(new DOMException('aborted', 'AbortError')));
      })) as unknown as typeof fetch;
    const c = client(slow);
    const err = await c.balance.get({ timeout: 20 }).catch((e) => e);
    expect(err).toBeInstanceOf(APITimeoutError);
    expect(err).toBeInstanceOf(APIConnectionError);
    expect(err).toBeInstanceOf(RoamifyError);
    expect(err.name).toBe('APITimeoutError');
    expect(err.status).toBeNull();
    expect(err.message).toMatch(/timed out after 20 ms/);
  });
});
