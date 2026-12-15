import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import type { EsimOrderResponse, EsimPackagesResponse } from '../src/index.js';
import { client, fakeFetch, json } from './helpers.js';

const fx = JSON.parse(readFileSync(new URL('./fixtures.json', import.meta.url), 'utf8'));

describe('decoding', () => {
  it('returns the whole envelope of a package list, pagination included, and keeps unknown fields', async () => {
    const f = fakeFetch(json(200, fx.packages));
    const res: EsimPackagesResponse = await client(f.fetch).esims.listPackages({ countryCode: 'JP', pageSize: 50 });
    expect(res.status).toBe('success');
    expect(res.pagination?.totalItems).toBe(1);
    const dest = res.data!.packages![0];
    expect(dest.countryCode).toBe('JP');
    expect(dest.packages![0].packageId).toBe('esim-japan-7days-3gb-all');
    expect(dest.packages![0].apn).toBeNull();
    expect((dest.packages![0] as Record<string, unknown>).futurePackageField).toEqual({ nested: true });
    expect((res as Record<string, unknown>).futureTopLevel).toBe('ignored by older clients');
    expect(f.calls[0].url).toBe('https://api.getroamify.com/api/esim/packages?pageSize=50&countryCode=JP');
  });

  it('decodes an order', async () => {
    const f = fakeFetch(json(200, fx.order));
    const res: EsimOrderResponse = await client(f.fetch).orders.create({
      items: [{ packageId: 'esim-japan-7days-3gb-all', quantity: 1 }],
      referenceId: 'my-order-1001',
    });
    expect(res.data?.id).toBe('ord_7f3c1a');
    expect(res.data?.items?.[0].esimId).toBe('esim_91ab');
  });

  it('decodes usage with nulls and exchange rates', async () => {
    const f = fakeFetch(json(200, fx.usage), json(200, fx.rates));
    const c = client(f.fetch);
    const usage = await c.esims.getUsage({ iccid: '8988000000000000001' });
    expect(usage.data?.remainingData).toBe(2048.5);
    expect(usage.data?.allowedSms).toBeNull();
    const rates = await c.exchangeRates.get({ source: 'USD', target: 'EUR,JPY' });
    expect(rates.data?.map((r) => r.target)).toEqual(['EUR', 'JPY']);
    expect(f.calls[1].url).toBe('https://api.getroamify.com/api/rates?source=USD&target=EUR%2CJPY');
  });

  it('returns esims.list data as plain JSON in both shapes', async () => {
    const f = fakeFetch(json(200, fx.esimsArray), json(200, fx.esimsByReference));
    const c = client(f.fetch);
    const list = await c.esims.list({ limit: 10 });
    expect(Array.isArray(list.data)).toBe(true);
    const byRef = await c.esims.list({ referenceId: 'my-order-1001' });
    expect(byRef.data).toEqual({ esims: [{ id: 'esim_91ab', iccid: '8988000000000000001', status: 'active' }] });
  });
});
