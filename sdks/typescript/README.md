# Roamify SDK for TypeScript and JavaScript

Official client for the Roamify partner API: eSIMs, orders, vouchers, refunds, travel insurance, exchange rates
and affiliate packages. Node.js 18+, no runtime dependencies (it uses the global `fetch`), ESM and CommonJS,
full type declarations.

> **Not yet published.** `@roamify/sdk` 0.1.0 is not on npm yet. Until it is, build it from this repository
> (`npm install && npm run build` in `sdks/typescript`) and install the folder or a `npm pack` tarball.

## Install

```bash
npm install @roamify/sdk
```

## Environments

| Environment | Base URL |
|---|---|
| `production` (default) | `https://api.getroamify.com` |
| `development` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `baseUrl` overrides both (for a proxy or a mock
server).

## Quick start

```ts
import { Roamify, RoamifyError } from '@roamify/sdk';

const roamify = new Roamify({
  apiKey: process.env.ROAMIFY_API_KEY, // the default: the Partner Portal access token
  environment: 'development',          // the default is 'production'
});

// 1. Packages for Japan
const catalog = await roamify.esims.listPackages({ countryCode: 'JP' });
const pkg = catalog.data?.packages?.[0]?.packages?.[0];

// 2. Order one, with your own referenceId (store it before you send the order)
const order = await roamify.orders.create({
  items: [{ packageId: pkg!.packageId!, quantity: 1 }],
  referenceId: 'my-order-1001',
});

// 3. Generate the eSIM profile, then read its usage
const applied = await roamify.esims.provision({ referenceId: 'my-order-1001' });
const esims = applied.data as Array<{ iccid: string }>; // one eSIM for esimId, an array for referenceId
const usage = await roamify.esims.getUsage({ iccid: esims[0].iccid });
console.log(order.data?.id, usage.data?.remainingData, usage.data?.allowedData);
```

`orders.createInstant` orders and fulfils in one call (no `esims.provision`); give it a generous timeout.

Options:

```ts
const roamify = new Roamify({
  apiKey: 'token',              // default: ROAMIFY_API_KEY
  environment: 'production',    // or 'development'
  baseUrl: 'http://localhost:4010', // optional override, wins over environment
  maxRetries: 2,                // default 0: no retries
  timeout: 60_000,              // per request, in ms (default 60 s)
  fetch: myFetch,               // optional fetch implementation (tests, proxies)
});
```

Every method takes its options last: `roamify.orders.createInstant(body, { timeout: 120_000, signal })`.

## Calls

A path parameter is the first argument. Query parameters are one object with the API's own names
(`{ countryCode: 'JP', pageSize: 50 }`). A request body is a plain object or the generated model type. Every
call resolves to the API's whole answer, `{ status, data, ... }`, so top-level fields such as `pagination` stay
reachable; fields the SDK does not know yet are kept as they are. `esims.provision` and `esims.list` return `data` as
plain JSON because its shape depends on what you send.

| Resource | Method | HTTP |
|---|---|---|
| `health` | `check()` | `GET /api/health` |
| `esims` | `listCountries({ geography })` | `GET /api/esim/countries` |
| | `listPackages({ countryCode, page, pageSize, ... })` | `GET /api/esim/packages` |
| | `listDevices()` | `GET /api/compatible-devices` |
| | `provision({ esimId \| referenceId, startDate })` | `POST /api/esim/apply` |
| | `get({ iccid \| esimId })` | `GET /api/esim` |
| | `list({ status, limit, referenceId })` | `GET /api/esims` |
| | `getUsage({ iccid })` | `GET /api/esim/usage` |
| | `getUsageRecords({ iccid })` | `GET /api/esim/usage/details` |
| | `listTopUps({ iccid, ... })` | `GET /api/esim/topup/packages` |
| | `listPackageHistory({ iccid })` | `GET /api/esim/history` |
| | `sendSms(body)` | `POST /api/esim/sms` |
| | `createInstallGuide({ iccid \| esimId })` | `POST /api/esim/link` |
| | `listEvents({ iccid \| esimId \| referenceId })` | `GET /api/esim/events` |
| `orders` | `create({ items, referenceId })` | `POST /api/esim/order` |
| | `createInstant({ items, referenceId })` | `POST /api/esim/order/instant` |
| | `topUp({ iccid, packageId, referenceId })` | `POST /api/esim/order/topup` |
| | `get({ orderId \| referenceId })` | `GET /api/esim/order` |
| | `list({ status, limit })` | `GET /api/esim/orders` |
| `balance` | `get()` | `GET /api/balance` |
| `vouchers` | `create({ packageId, quantity, ... })` | `POST /api/esim/vouchers` |
| | `list({ referenceId, status, packageId, limit })` | `GET /api/esim/vouchers` |
| | `get(voucherId)` | `GET /api/esim/voucher/{voucherId}` |
| | `getByCode(code)` | `GET /api/esim/voucher/code/{code}` |
| | `revoke(voucherId)` | `PUT /api/esim/voucher/{voucherId}/revoke` |
| `refunds` | `create(body)` | `POST /api/refund` |
| | `createMany(body)` | `POST /api/refund/bulk` |
| | `get({ refundId \| esimId \| iccid })` | `GET /api/refund` |
| | `list({ status, iccid, esimId, limit, cursor })` | `GET /api/refunds` |
| | `cancel(refundId)` | `PUT /api/refund/{refundId}/cancel` |
| `insurance` | `listCountries({ geography })` | `GET /api/insurance/countries` |
| | `listPackages({ countryCode, day, ... })` | `GET /api/insurance/packages` |
| | `getPackage({ packageId })` | `GET /api/insurance/package` |
| | `createOrder(body)` | `POST /api/insurance/order` |
| | `getOrder({ orderId \| referenceId })` | `GET /api/insurance/order` |
| | `listOrders({ status, limit })` | `GET /api/insurance/orders` |
| | `issuePolicy(body)` | `POST /api/insurance/apply` |
| | `getPolicy({ policyId })` | `GET /api/insurance/policy` |
| | `listPolicies({ orderId, status, limit })` | `GET /api/insurance/policies` |
| `rates` | `listCurrencies()` | `GET /api/currencies` |
| | `get({ source, target, datetime, from, to, interval })` | `GET /api/rates` |
| `affiliate` | `listLinks(partnerSlug, { countryCode, ... })` | `GET /api/esim/{partnerSlug}/packages` |

`a | b` means "send exactly one of them". The full parameter and field lists are in the
[API reference](https://docs.getroamify.com) and in the generated types (`EsimPackagesResponse`,
`CreateEsimOrderRequest`, ...), all exported from `@roamify/sdk`.

## Errors

Every failure rejects with a `RoamifyError`:

| Field | Meaning |
|---|---|
| `status` | HTTP status; `null` for a network error or timeout (then `cause` holds the original error) |
| `message` | the API's `message`, else its `error`, else the HTTP reason |
| `code` | the API's `code` when it sends one (refunds: `REFUND_NOT_ELIGIBLE`, ...), else `null` |
| `body` | the parsed JSON error body, or the raw text |
| `headers` | the response headers |

```ts
try {
  await roamify.refunds.create({ productType: 'esim', esimId, reason: 'TRIP_CANCELLED' });
} catch (err) {
  if (err instanceof RoamifyError && err.code === 'REFUND_NOT_ELIGIBLE') {
    // tell the customer
  } else {
    throw err;
  }
}
```

The error thrown is a named subclass of `RoamifyError` when one fits, so one case can be caught without reading
`status`. Each is still a `RoamifyError` with the fields above:

| Class | When |
|---|---|
| `BadRequestError` | `400` |
| `AuthenticationError` | `401`, and the `404` of an unknown access token (`API key not found`) |
| `PermissionDeniedError` | `403` |
| `NotFoundError` | any other `404` |
| `ConflictError` | `409` |
| `UnprocessableEntityError` | `422` |
| `RateLimitError` | `429` |
| `InternalServerError` | `500` and above |
| `APIConnectionError` | no answer arrived (network error); `status` is `null` |
| `APITimeoutError` | the request timed out (also an `APIConnectionError`) |

Any other status throws the base `RoamifyError`.

```ts
import { NotFoundError, RateLimitError } from '@roamify/sdk';

try {
  await roamify.vouchers.get(voucherId);
} catch (err) {
  if (err instanceof NotFoundError) {
    // no such voucher
  } else if (err instanceof RateLimitError) {
    // slow down: err.headers?.['retry-after']
  } else {
    throw err;
  }
}
```

An unknown access token answers `404` (`API key not found`), thrown as `AuthenticationError`. The instant order's
`400` carries a `recovery` object in `err.body` when the order was created but the eSIM needs a `startDate`: finish it with
`esims.provision`.

## Retries

Retries are off (`maxRetries: 0`). With `maxRetries > 0` the SDK retries:

- `429` for every method: the API rejects it before the endpoint runs, so nothing happened;
- network errors, timeouts and `500`, `502`, `503`, `504` for `GET` only.

It never retries a `POST` or `PUT` after a `5xx` or a network error: the request may have reached the API, and a
second attempt could create a second order, voucher batch or insurance policy. Waits grow exponentially from
500 ms (full jitter, at most 30 s) and follow `Retry-After` when the API sends it (also capped at 30 s).

To recover an order whose answer you did not get, send your own `referenceId` with every order and look it up
before ordering again: `orders.get({ referenceId })`. The API refuses a second order with the same `referenceId`
(`409`), so repeating the same request cannot buy twice.

## Webhooks

Roamify signs each webhook with `X-Roamify-Signature`, the hex HMAC-SHA256 of the raw body with your webhook
secret. Verify it on the raw body, before parsing JSON:

```ts
import express from 'express';
import { Webhooks, WEBHOOK_SIGNATURE_HEADER } from '@roamify/sdk';

app.post('/webhooks/roamify', express.raw({ type: 'application/json' }), (req, res) => {
  const ok = Webhooks.verifySignature(req.body, req.get(WEBHOOK_SIGNATURE_HEADER), process.env.ROAMIFY_WEBHOOK_SECRET);
  if (!ok) return res.sendStatus(401);
  const event = JSON.parse(req.body.toString('utf8'));
  // ...
  res.sendStatus(200);
});
```

The comparison is constant-time; an empty or missing signature or secret returns `false`.

## Development

```bash
npm install
npm run build   # dist/: ESM, CommonJS and .d.ts
npm test        # vitest, no network
```

`src/generated/` is generated by [openapi-generator](https://openapi-generator.tech) 7.17.0 (`typescript-fetch`)
from `spec/openapi.json`; do not edit it. Regenerate with `scripts/generate.sh typescript` from the repository
root. The client (`src/client.ts`), errors, retries and webhooks are hand-written.
