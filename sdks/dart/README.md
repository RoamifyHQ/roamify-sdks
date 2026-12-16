# Roamify Dart SDK

Client library for the Roamify partner API: eSIM catalog and orders, eSIM profiles and usage, vouchers,
refunds, travel insurance, exchange rates and affiliate packages.

- pub package `roamify`, version 0.1.0, Dart 3. Runs on the Dart VM and Flutter (Android, iOS, desktop);
  not on the web yet, because the generated models import `dart:io`.
- Depends on `package:http` (transport), `package:crypto` (webhooks), and `collection`, `intl` and `meta`
  (used by the generated models).
- Models are generated from [`spec/openapi.json`](../../spec/openapi.json) with openapi-generator 7.17.0
  (`dart`, native serialization). The client (`Roamify`) is hand-written.

> The package is not published to pub.dev yet. Until it is, depend on it from Git or a path.

## Install

```yaml
dependencies:
  roamify:
    git:
      url: https://github.com/RoamifyHQ/roamify-sdks
      path: sdks/dart
```

Once published: `dart pub add roamify:0.1.0`.

## Environments

| `RoamifyEnvironment` | Base URL |
|---|---|
| `production` (default) | `https://api.getroamify.com` |
| `development` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `baseUrl` overrides the environment (a proxy or a mock server).
`RoamifyEnvironment.parse('development')` reads one from configuration and rejects unknown names.

```dart
final roamify = Roamify(
  Platform.environment['ROAMIFY_API_KEY'], // null: read ROAMIFY_API_KEY
  environment: RoamifyEnvironment.development, // default: production
  // baseUrl: 'http://localhost:4010',       // wins over environment
  maxRetries: 2, // default: 0 (no retries)
  timeout: const Duration(seconds: 60), // default: 60 s per request
  // httpClient: myClient,                    // any package:http Client (proxies, tests)
);
```

Every request sends `Authorization: Bearer <apiKey>` and `User-Agent: roamify-dart/0.1.0`.
Reuse one client, and call `close()` when done (a `httpClient` you pass in is left open).

## Quick start

```dart
import 'dart:io';

import 'package:roamify/roamify.dart';

Future<void> main() async {
  final roamify = Roamify(Platform.environment['ROAMIFY_API_KEY']);
  try {
    // 1. eSIM packages for Japan
    final catalog = await roamify.esims.listPackages(countryCode: 'JP');
    final package = catalog.data!.packages.first.packages.first;
    print('${package.packageId}: ${package.package}, ${package.price}');

    // 2. Order it. referenceId is your own id for this purchase: store it before you call,
    //    and use it to look the order up if you are not sure the call went through.
    final order = await roamify.orders.create(CreateEsimOrderRequest(
      items: [OrderItemInput(packageId: package.packageId!, quantity: 1)],
      referenceId: 'order-2026-0001',
    ));
    final esimId = order.data!.items.first.esimId!;

    // 3. The eSIM's ICCID, then its usage
    final esim = await roamify.esims.get(esimId: esimId);
    final usage = await roamify.esims.getUsage(iccid: esim.data!.iccid!);
    print('${usage.data!.remainingData} of ${usage.data!.allowedData} left');
  } finally {
    roamify.close();
  }
}
```

## Calls

- Resources are fields of the client (`roamify.esims`, `roamify.rates`); methods are camelCase and return a `Future`.
- A path parameter is the first argument: `roamify.vouchers.get('voucher-id')`.
- Query parameters are named arguments with the API's names (`listPackages(countryCode: 'JP', days: 7)`); null ones are not sent.
- A request body is the generated model (`CreateEsimOrderRequest(...)`) or a plain `Map`. Unset (null) fields of a
  model are left out of the JSON, because the API rejects `null` for optional fields.
- Every method also takes `timeout:` for that call.
- The answer is the whole generated response model (`status`, `data`, ...), so top-level fields such as `pagination` stay
  reachable. Unknown fields are ignored. `esims.provision` and `esims.list` return `data` as plain JSON (`Map` or `List`),
  because its shape depends on the input.

| Resource | Method | HTTP | What it does |
|---|---|---|---|
| `health` | `check()` | `GET /api/health` | Check API health |
| `esims` | `listCountries({...})` | `GET /api/esim/countries` | Get eSIM supported countries |
|  | `listPackages({...})` | `GET /api/esim/packages` | Get eSIM packages |
|  | `listDevices()` | `GET /api/compatible-devices` | Get eSIM compatible devices |
|  | `provision(body)` | `POST /api/esim/apply` | Provision an eSIM profile |
|  | `get({...})` | `GET /api/esim` | Get eSIM by ICCID or eSIM ID |
|  | `list({...})` | `GET /api/esims` | Get eSIMs list |
|  | `getUsage({iccid})` | `GET /api/esim/usage` | Get eSIM usage |
|  | `getUsageRecords({iccid})` | `GET /api/esim/usage/details` | Get eSIM usage details |
|  | `listTopUps({iccid, ...})` | `GET /api/esim/topup/packages` | Get eSIM compatible top-ups |
|  | `listPackageHistory({iccid})` | `GET /api/esim/history` | Get eSIM packages history |
|  | `sendSms(body)` | `POST /api/esim/sms` | Send SMS |
|  | `createInstallGuide(body)` | `POST /api/esim/link` | Create a hosted installation guide link |
|  | `listEvents({...})` | `GET /api/esim/events` | Get eSIM events |
| `orders` | `create(body)` | `POST /api/esim/order` | Create eSIM order |
|  | `createInstant(body)` | `POST /api/esim/order/instant` | Create instant eSIM order |
|  | `topUp(body)` | `POST /api/esim/order/topup` | Create top-up order |
|  | `get({...})` | `GET /api/esim/order` | Get eSIM order |
|  | `list({...})` | `GET /api/esim/orders` | Get eSIM orders |
| `balance` | `get()` | `GET /api/balance` | Get account balance |
| `vouchers` | `create(body)` | `POST /api/esim/vouchers` | Create vouchers |
|  | `list({...})` | `GET /api/esim/vouchers` | Get vouchers |
|  | `get(voucherId)` | `GET /api/esim/voucher/{voucherId}` | Get voucher |
|  | `getByCode(code)` | `GET /api/esim/voucher/code/{code}` | Get voucher by code |
|  | `revoke(voucherId)` | `PUT /api/esim/voucher/{voucherId}/revoke` | Revoke voucher |
| `refunds` | `create(body)` | `POST /api/refund` | Create a refund request |
|  | `createMany(body)` | `POST /api/refund/bulk` | Create refund requests in bulk |
|  | `get({...})` | `GET /api/refund` | Get a refund request |
|  | `list({...})` | `GET /api/refunds` | List refund requests |
|  | `cancel(refundId)` | `PUT /api/refund/{refundId}/cancel` | Cancel a refund request |
| `insurance` | `listCountries({...})` | `GET /api/insurance/countries` | Get insurance countries |
|  | `listPackages({...})` | `GET /api/insurance/packages` | Get insurance packages |
|  | `getPackage({packageId})` | `GET /api/insurance/package` | Get a single insurance package |
|  | `createOrder(body)` | `POST /api/insurance/order` | Create insurance order |
|  | `getOrder({...})` | `GET /api/insurance/order` | Get insurance order |
|  | `listOrders({...})` | `GET /api/insurance/orders` | Get insurance orders |
|  | `issuePolicy(body)` | `POST /api/insurance/apply` | Issue a reserved insurance policy to a named traveller |
|  | `getPolicy({policyId})` | `GET /api/insurance/policy` | Get insurance policy |
|  | `listPolicies({...})` | `GET /api/insurance/policies` | Get insurance policies |
| `rates` | `listCurrencies()` | `GET /api/currencies` | Get supported currencies |
|  | `get({...})` | `GET /api/rates` | Get exchange rates |
| `affiliate` | `listLinks(partnerSlug, {...})` | `GET /api/esim/{partnerSlug}/packages` | List packages with your affiliate referral links |

## Errors

Every non-2xx answer throws `RoamifyException`:

| Field | Value |
|---|---|
| `status` | HTTP status; null for a network error or a timeout, with the original error in `cause` |
| `message` | the body's `message`, else its `error`, else the HTTP reason |
| `code` | the body's `code` (refund endpoints, e.g. `REFUND_NOT_ELIGIBLE`), else null |
| `body` | the parsed JSON body (`Map`/`List`), or the raw text |
| `headers` | response headers, lowercase names |

The API answers errors in three forms: `{message, status: "failed"}`, `{message, status, code, ...}` on refund endpoints,
and `{error}` for validation errors and unexpected 500s. An unknown access token answers `404` ("API key not found").
When an instant order needs a travel date, its `400` carries a `recovery` object in `body`.

The exception actually thrown is a subclass of `RoamifyException` chosen by status, so you can catch one case without
reading `status`. Each one still has every field above.

| Exception | When |
|---|---|
| `BadRequestException` | `400` |
| `AuthenticationException` | `401`; also a `404` whose `code` is `API_KEY_NOT_FOUND` or whose message says "API key not found" |
| `PermissionDeniedException` | `403` |
| `NotFoundException` | any other `404` |
| `ConflictException` | `409` |
| `UnprocessableEntityException` | `422` |
| `RateLimitException` | `429` |
| `InternalServerException` | `500` and above |
| `ApiConnectionException` | no answer arrived (network error); `status` is null |
| `ApiTimeoutException` | the request timed out; a subclass of `ApiConnectionException` |

Any other status throws `RoamifyException` itself.

```dart
try {
  final order = await roamify.orders.get(referenceId: 'my-ref-1');
  print(order.data);
} on NotFoundException {
  // no order with that referenceId yet: safe to place it
} on RateLimitException catch (e) {
  // too many requests; e.headers['retry-after'] may say how long to wait (or set maxRetries)
  print('Rate limited: ${e.message}');
} on ApiTimeoutException {
  // no answer in time; the request may still have reached the API
}
```

```dart
try {
  await roamify.refunds.create({
    'productType': 'esim',
    'iccid': '8988000000000000001',
    'reason': 'OTHER',
    'notes': 'Trip cancelled',
  });
} on RoamifyException catch (e) {
  if (e.code == 'REFUND_NOT_ELIGIBLE') {
    print((e.body as Map)['reasons']);
  } else {
    rethrow;
  }
}
```

## Retries

Off by default (`maxRetries: 0`: one attempt). With `maxRetries > 0`:

- `429` is retried for every method (the API rejects it before the endpoint runs);
- network errors, timeouts and `500`, `502`, `503`, `504` are retried only for `GET`;
- the wait is exponential from 500 ms (x2 per attempt, full jitter), capped at 30 s; a `Retry-After` header
  (seconds or HTTP date) is honoured, capped at 30 s.

A `POST` or `PUT` is never retried after a 5xx or a network error: the request may have reached the API, and
repeating it could create a second order, voucher batch or insurance policy. Send a `referenceId` with every order
instead, and after an unclear failure look the order up with `roamify.orders.get(referenceId: ...)` before you try
again (a repeated `referenceId` answers `409`).

## Webhooks

```dart
// shelf: read the raw body before any JSON parsing
final rawBody = await request.readAsString();
final signature = request.headers[Webhooks.signatureHeader.toLowerCase()]; // X-Roamify-Signature

if (!Webhooks.verifySignature(rawBody, signature, webhookSecret)) {
  return Response.forbidden('bad signature');
}
```

The signature is the hex HMAC-SHA256 of the raw body (a `String` or the bytes) with your webhook secret; it is
compared in constant time. An empty signature or secret returns false.

## Development

```bash
cd sdks/dart
dart pub get
dart analyze
dart test                         # unit tests, no network (package:http MockClient)
../../scripts/generate.sh dart    # regenerate the models from spec/openapi.json
```

`generate.sh` holds the exact generator command. Files listed in `.openapi-generator-ignore` (`lib/roamify.dart`,
`lib/src/`, tests, project files) are hand-written; `lib/api.dart` and everything it includes (`lib/model/`,
`lib/api/`, `lib/auth/`, `lib/api_*.dart`) are generated and must not be edited by hand. The generated `ApiClient` and
`*Api` classes are not exported; use `Roamify`.
