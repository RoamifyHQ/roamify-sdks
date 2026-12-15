// End to end over the real global fetch against a local HTTP server (never a Roamify host).
import { createServer, type IncomingMessage, type Server } from 'node:http';
import type { AddressInfo } from 'node:net';
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { Roamify, RoamifyError } from '../src/index.js';

let server: Server;
let baseUrl: string;
const seen: { method?: string; url?: string; headers: IncomingMessage['headers']; body: string }[] = [];

beforeAll(async () => {
  server = createServer((req, res) => {
    let body = '';
    req.on('data', (c) => (body += c));
    req.on('end', () => {
      seen.push({ method: req.method, url: req.url, headers: req.headers, body });
      if (req.url?.startsWith('/api/esim/voucher/')) {
        res.writeHead(404, { 'content-type': 'application/json' });
        res.end(JSON.stringify({ message: 'Voucher not found', status: 'failed' }));
        return;
      }
      res.writeHead(200, { 'content-type': 'application/json' });
      res.end(JSON.stringify({ status: 'success', data: { balance: 120.5, currency: 'USD' } }));
    });
  });
  await new Promise<void>((resolve) => server.listen(0, '127.0.0.1', resolve));
  baseUrl = `http://127.0.0.1:${(server.address() as AddressInfo).port}`;
});

afterAll(() => new Promise<void>((resolve) => server.close(() => resolve())));

describe('local HTTP server', () => {
  it('sends the headers and decodes the answer', async () => {
    const roamify = new Roamify({ apiKey: 'test_key', baseUrl });
    const res = await roamify.balance.get();
    expect(res.data).toEqual({ balance: 120.5, currency: 'USD' });
    const req = seen.at(-1)!;
    expect(req.method).toBe('GET');
    expect(req.url).toBe('/api/balance');
    expect(req.headers.authorization).toBe('Bearer test_key');
    expect(req.headers['user-agent']).toBe('roamify-typescript/0.1.0');
  });

  it('raises RoamifyError for a 404', async () => {
    const roamify = new Roamify({ apiKey: 'test_key', baseUrl });
    const err = await roamify.vouchers.get('v 1').catch((e) => e);
    expect(err).toBeInstanceOf(RoamifyError);
    expect(err.status).toBe(404);
    expect(err.message).toBe('Voucher not found');
    expect(seen.at(-1)!.url).toBe('/api/esim/voucher/v%201');
  });
});
