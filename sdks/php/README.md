# Roamify PHP SDK

Official PHP client for the Roamify partner API: eSIMs, orders, vouchers, refunds, insurance, exchange rates and
affiliate packages. Composer package `roamify/sdk`, namespace `Roamify`, PHP 8.1+, Guzzle 7.

> **Not yet published.** The package is not on Packagist yet. Packagist needs `composer.json` at the root of a
> repository, and this SDK lives in `sdks/php/` of the
> [roamify-sdks](https://github.com/RoamifyHQ/roamify-sdks) monorepo, so publishing needs a split repository (for
> example `RoamifyHQ/roamify-php`). Until then, install it from a path or VCS repository (below).

## Install

From a checkout of this repository (path repository):

```json
{
    "repositories": [{ "type": "path", "url": "../roamify-sdks/sdks/php" }],
    "require": { "roamify/sdk": "^0.1" }
}
```

Once published: `composer require roamify/sdk`.

## Environments

| Environment | Base URL |
|---|---|
| `production` (default) | `https://api.getroamify.com` |
| `development` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `baseUrl` (a proxy or mock server) wins over
`environment`.

```php
use Roamify\Roamify;

$roamify = new Roamify('your-access-token');           // production
$roamify = new Roamify([
    'apiKey' => getenv('ROAMIFY_API_KEY'),              // default: the ROAMIFY_API_KEY environment variable
    'environment' => 'development',                     // 'production' (default) or 'development'
    'baseUrl' => null,                                  // optional override
    'maxRetries' => 2,                                  // default 0: no retries
    'timeout' => 60,                                    // seconds per request (default 60)
    'handler' => null,                                  // optional Guzzle handler or HandlerStack (tests, proxies)
]);
```

The key is the Access Token from the Roamify Partner Portal (API Keys). Every request sends
`Authorization: Bearer <key>` and `User-Agent: roamify-php/0.1.0`.

## Quick start

```php
use Roamify\Roamify;
use Roamify\RoamifyException;

$roamify = new Roamify(['apiKey' => getenv('ROAMIFY_API_KEY'), 'environment' => 'development']);

// 1. Packages for Japan (query parameters use the API's own names).
$found = $roamify->esims->listPackages(['countryCode' => 'JP']);
$package = $found->getData()->getPackages()[0]->getPackages()[0];
echo $package->getPackageId(), ' ', $package->getPrice(), PHP_EOL;

// 2. Order it with your own referenceId (unique per order; a reused one answers 409).
$order = $roamify->orders->create([
    'items' => [['packageId' => $package->getPackageId(), 'quantity' => 1]],
    'referenceId' => 'order-1001',
]);
echo $order->getData()->getId(), ' ', $order->getData()->getStatus(), PHP_EOL;

// 3. Generate the eSIM profile(s) for that order, then read usage.
$esims = $roamify->esims->provision(['referenceId' => 'order-1001'])->getData(); // plain array
$usage = $roamify->esims->getUsage(['iccid' => $esims[0]['iccid']]);
echo $usage->getData()->getRemainingData(), PHP_EOL;
```

Calls follow one shape: a path parameter is the first argument, query parameters are one array, a request body is
the generated model (`Roamify\Model\...`) or a plain array (sent as it is), and per-call options (`['timeout' => 120]`)
come last. Answers are the generated response models with the whole `{status, data, ...}` envelope, so top-level
fields such as `pagination` stay reachable. Unknown fields in answers are ignored. `esims->provision` and `esims->list`
return `data` as plain JSON (arrays), because its shape depends on the request.

## Resources and methods

| Resource | Method | HTTP | Returns |
|---|---|---|---|
| `health` | `$roamify->health->check()` | `GET /api/health` | `HealthResponse` |
| `esims` | `$roamify->esims->listCountries($query)` | `GET /api/esim/countries` | `EsimCountriesResponse` |
| `esims` | `$roamify->esims->listPackages($query)` | `GET /api/esim/packages` | `EsimPackagesResponse` |
| `esims` | `$roamify->esims->listDevices()` | `GET /api/compatible-devices` | `CompatibleDevicesResponse` |
| `esims` | `$roamify->esims->provision($body)` | `POST /api/esim/apply` | `ApplyEsimProfileResponse` |
| `esims` | `$roamify->esims->get($query)` | `GET /api/esim` | `EsimResponse` |
| `esims` | `$roamify->esims->list($query)` | `GET /api/esims` | `EsimsResponse` |
| `esims` | `$roamify->esims->getUsage(['iccid' => ...])` | `GET /api/esim/usage` | `EsimUsageResponse` |
| `esims` | `$roamify->esims->getUsageRecords(['iccid' => ...])` | `GET /api/esim/usage/details` | `EsimUsageDetailsResponse` |
| `esims` | `$roamify->esims->listTopUps(['iccid' => ...])` | `GET /api/esim/topup/packages` | `TopUpPackagesResponse` |
| `esims` | `$roamify->esims->listPackageHistory(['iccid' => ...])` | `GET /api/esim/history` | `EsimPackagesHistoryResponse` |
| `esims` | `$roamify->esims->sendSms($body)` | `POST /api/esim/sms` | `SendEsimSmsResponse` |
| `esims` | `$roamify->esims->createInstallGuide($body)` | `POST /api/esim/link` | `EsimLinkResponse` |
| `esims` | `$roamify->esims->listEvents($query)` | `GET /api/esim/events` | `EsimEvents` |
| `orders` | `$roamify->orders->create($body)` | `POST /api/esim/order` | `EsimOrderResponse` |
| `orders` | `$roamify->orders->createInstant($body)` | `POST /api/esim/order/instant` | `InstantEsimOrderResponse` |
| `orders` | `$roamify->orders->topUp($body)` | `POST /api/esim/order/topup` | `EsimOrderResponse` |
| `orders` | `$roamify->orders->get($query)` | `GET /api/esim/order` | `EsimOrderResponse` |
| `orders` | `$roamify->orders->list($query)` | `GET /api/esim/orders` | `EsimOrdersResponse` |
| `balance` | `$roamify->balance->get()` | `GET /api/balance` | `BalanceResponse` |
| `vouchers` | `$roamify->vouchers->create($body)` | `POST /api/esim/vouchers` | `CreateVouchersResponse` |
| `vouchers` | `$roamify->vouchers->list($query)` | `GET /api/esim/vouchers` | `VouchersResponse` |
| `vouchers` | `$roamify->vouchers->get($voucherId)` | `GET /api/esim/voucher/{voucherId}` | `VoucherResponse` |
| `vouchers` | `$roamify->vouchers->getByCode($code)` | `GET /api/esim/voucher/code/{code}` | `VoucherResponse` |
| `vouchers` | `$roamify->vouchers->revoke($voucherId)` | `PUT /api/esim/voucher/{voucherId}/revoke` | `RevokeVoucherResponse` |
| `refunds` | `$roamify->refunds->create($body)` | `POST /api/refund` | `CreateRefundResponse` |
| `refunds` | `$roamify->refunds->createMany($body)` | `POST /api/refund/bulk` | `BulkRefundResponse` |
| `refunds` | `$roamify->refunds->get($query)` | `GET /api/refund` | `RefundRequestResponse` |
| `refunds` | `$roamify->refunds->list($query)` | `GET /api/refunds` | `RefundRequestsResponse` |
| `refunds` | `$roamify->refunds->cancel($refundId)` | `PUT /api/refund/{refundId}/cancel` | `RefundRequestResponse` |
| `insurance` | `$roamify->insurance->listCountries($query)` | `GET /api/insurance/countries` | `InsuranceCountriesResponse` |
| `insurance` | `$roamify->insurance->listPackages($query)` | `GET /api/insurance/packages` | `InsurancePackagesResponse` |
| `insurance` | `$roamify->insurance->getPackage(['packageId' => ...])` | `GET /api/insurance/package` | `InsurancePackageResponse` |
| `insurance` | `$roamify->insurance->createOrder($body)` | `POST /api/insurance/order` | `InsuranceOrderResponse` |
| `insurance` | `$roamify->insurance->getOrder($query)` | `GET /api/insurance/order` | `InsuranceOrderResponse` |
| `insurance` | `$roamify->insurance->listOrders($query)` | `GET /api/insurance/orders` | `InsuranceOrdersResponse` |
| `insurance` | `$roamify->insurance->issuePolicy($body)` | `POST /api/insurance/apply` | `InsurancePolicyResponse` |
| `insurance` | `$roamify->insurance->getPolicy(['policyId' => ...])` | `GET /api/insurance/policy` | `InsurancePolicyResponse` |
| `insurance` | `$roamify->insurance->listPolicies($query)` | `GET /api/insurance/policies` | `InsurancePoliciesResponse` |
| `rates` | `$roamify->rates->listCurrencies()` | `GET /api/currencies` | `CurrenciesResponse` |
| `rates` | `$roamify->rates->get($query)` | `GET /api/rates` | `ExchangeRatesResponse` |
| `affiliate` | `$roamify->affiliate->listLinks($partnerSlug, $query)` | `GET /api/esim/{partnerSlug}/packages` | `AffiliatePackagesResponse` |

## Errors

Every failure is a `Roamify\RoamifyException` (a `RuntimeException`; the class thrown is one of the named errors below):

| Method | Value |
|---|---|
| `getStatus()` | HTTP status; `null` for a network error (the original error is `getPrevious()`) |
| `getMessage()` | the body's `message`, else `error`, else the HTTP reason |
| `getErrorCode()` | the API's string code or `null` (refund endpoints send one, for example `REFUND_NOT_ELIGIBLE`) |
| `getBody()` | the parsed JSON body (array), or the raw text |
| `getHeaders()` | the answer's headers |

`getCode()` is PHP's integer code: the HTTP status, or `0` for a network error. The API answers in three forms:
`{message, status: "failed"}`, `{message, status, code, ...}` on refunds, and `{error}` for validation errors and
unexpected 500s. An unknown access token answers `404` ("API key not found"). The instant order's `400` carries a
`recovery` object in `getBody()` when the order was created but needs a travel date: finish it with `esims->provision`.

```php
try {
    $roamify->refunds->create(['productType' => 'esim', 'iccid' => $iccid, 'reason' => 'NO_CONNECTIVITY']);
} catch (RoamifyException $error) {
    if ($error->getErrorCode() === 'REFUND_NOT_ELIGIBLE') {
        // ...
    }
    error_log($error->getStatus() . ' ' . $error->getMessage());
}
```

### Named errors

The exception actually thrown is a subclass of `RoamifyException` chosen by status, so you can catch one case without
reading `getStatus()`. Each one is still a `RoamifyException` with the same methods, in the `Roamify` namespace.

| Exception | When |
|---|---|
| `BadRequestException` | `400` |
| `AuthenticationException` | `401`; also a `404` whose code is `API_KEY_NOT_FOUND` or whose message contains "API key not found" |
| `PermissionDeniedException` | `403` |
| `NotFoundException` | any other `404` |
| `ConflictException` | `409` |
| `UnprocessableEntityException` | `422` |
| `RateLimitException` | `429` |
| `InternalServerException` | `500` and above |
| `ApiConnectionException` | no answer arrived (network error); `getStatus()` is `null` |
| `ApiTimeoutException` | the request timed out; also an `ApiConnectionException` |

Any other status throws `RoamifyException` itself.

```php
use Roamify\NotFoundException;
use Roamify\RateLimitException;
use Roamify\RoamifyException;

try {
    $order = $roamify->orders->get(['referenceId' => 'order-1001']);
} catch (NotFoundException $error) {
    // no order with this referenceId
} catch (RateLimitException $error) {
    $wait = $error->getHeaders()['Retry-After'][0] ?? '1';
    // wait, then try again (or set maxRetries)
} catch (RoamifyException $error) {
    error_log($error->getStatus() . ' ' . $error->getMessage());
}
```

Invalid arguments (a missing key, an unknown option or query parameter) throw `InvalidArgumentException`.

## Retries

Off by default. With `maxRetries > 0`:

- `429` is retried for every method: the API rejects it before the endpoint runs.
- Network errors and `500`, `502`, `503`, `504` are retried only for `GET`.
- Backoff starts at 500 ms and doubles per attempt with full jitter, capped at 30 s. `Retry-After` (seconds or an HTTP
  date) is honoured, capped at 30 s.

A `POST` or `PUT` is never retried after a 5xx or a network error: the first attempt may already have created an order,
a voucher batch or a policy. Send your own `referenceId` instead; after an unclear failure, look the order up with
`$roamify->orders->get(['referenceId' => 'order-1001'])` before you create it again (a reused `referenceId` answers `409`).

## Webhooks

Roamify signs each webhook with `X-Roamify-Signature`: the hex HMAC-SHA256 of the raw request body, keyed with your
webhook secret. Verify the raw body, before decoding it:

```php
use Roamify\Webhooks;

$raw = file_get_contents('php://input');
$signature = $_SERVER['HTTP_X_ROAMIFY_SIGNATURE'] ?? null; // header Webhooks::WEBHOOK_SIGNATURE_HEADER
if (!Webhooks::verifySignature($raw, $signature, getenv('ROAMIFY_WEBHOOK_SECRET'))) {
    http_response_code(401);
    exit;
}
$event = json_decode($raw, true);
```

The comparison is constant-time; an empty or missing signature or secret returns `false`.

## Development

```bash
composer install
vendor/bin/phpunit
```

`src/Api`, `src/Model` and the support classes are generated by openapi-generator 7.17.0 (`php`) from
`../../spec/openapi.json`; regenerate with `scripts/generate.sh php` from the repository root. The client
(`src/Roamify.php`, `src/Transport.php`, `src/Resources/`), `RoamifyException`, `Retry` and `Webhooks` are hand-written
and listed in `.openapi-generator-ignore`. Tests use Guzzle's `MockHandler` and never call a Roamify host.

## License

MIT
