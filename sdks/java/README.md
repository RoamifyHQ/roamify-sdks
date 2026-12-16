# Roamify Java SDK

Official Java client for the Roamify partner API: eSIMs, orders, vouchers, refunds, insurance, exchange rates and
affiliate packages. Maven `com.getroamify:roamify-sdk`, package `com.getroamify.sdk`, Java 11+, `java.net.http` and
Jackson.

> **Not yet published.** The artifact is not on Maven Central yet. Until it is, build it from this repository and
> install it into your local Maven repository (below).

## Install

```bash
cd sdks/java && mvn -q install -DskipTests
```

```xml
<dependency>
  <groupId>com.getroamify</groupId>
  <artifactId>roamify-sdk</artifactId>
  <version>0.2.0</version>
</dependency>
```

## Environments

| Environment | Base URL |
|---|---|
| `Roamify.Environment.PRODUCTION` (default) | `https://api.getroamify.com` |
| `Roamify.Environment.DEVELOPMENT` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `baseUrl` (a proxy or mock server) wins over
`environment`.

```java
Roamify roamify = new Roamify("your-access-token"); // production

Roamify roamify = Roamify.builder()
    .apiKey(System.getenv("ROAMIFY_API_KEY"))        // default: the ROAMIFY_API_KEY environment variable
    .environment(Roamify.Environment.DEVELOPMENT)    // PRODUCTION (default) or DEVELOPMENT
    .baseUrl(null)                                   // optional override
    .maxRetries(2)                                   // default 0: no retries
    .timeout(Duration.ofSeconds(60))                 // per request (default 60 s)
    .httpClient(null)                                // optional java.net.http.HttpClient (proxies, tests)
    .build();
```

The key is the Access Token from the Roamify Partner Portal (API Keys). Every request sends
`Authorization: Bearer <key>` and `User-Agent: roamify-java/0.2.0`. The client is thread-safe; share one instance.

## Quick start

```java
import com.getroamify.sdk.Roamify;
import com.getroamify.sdk.RoamifyException;
import com.getroamify.sdk.model.*;
import com.getroamify.sdk.params.EsimsGetUsageParams;
import com.getroamify.sdk.params.EsimsListPackagesParams;
import java.util.List;
import java.util.Map;

Roamify roamify = Roamify.builder()
    .apiKey(System.getenv("ROAMIFY_API_KEY"))
    .environment(Roamify.Environment.DEVELOPMENT)
    .build();

// 1. Packages for Japan (query parameters use the API's own names).
EsimPackagesResponse found = roamify.esims().listPackages(new EsimsListPackagesParams().countryCode("JP"));
EsimPackage pkg = found.getData().getPackages().get(0).getPackages().get(0);

// 2. Order it with your own referenceId (unique per order; a reused one answers 409).
EsimOrderResponse order = roamify.orders().create(new CreateEsimOrderRequest()
    .referenceId("order-1001")
    .addItemsItem(new OrderItemInput().packageId(pkg.getPackageId()).quantity(1)));
System.out.println(order.getData().getId() + " " + order.getData().getStatus());

// 3. Generate the eSIM profile(s) for that order, then read usage.
List<?> esims = (List<?>) roamify.esims().provision(new ApplyEsimProfileRequest().referenceId("order-1001")).getData();
String iccid = (String) ((Map<?, ?>) esims.get(0)).get("iccid");
EsimUsageResponse usage = roamify.esims().getUsage(new EsimsGetUsageParams().iccid(iccid));
System.out.println(usage.getData().getRemainingData());
```

Calls follow one shape: a path parameter is the first argument; query parameters are one small parameter object per
call (`com.getroamify.sdk.params.<Resource><Method>Params`, fluent setters with the API's names); a request body is the
generated model (`com.getroamify.sdk.model`) or a `Map` (sent as it is); `RequestOptions` comes last
(`new RequestOptions().timeout(Duration.ofSeconds(120))`). Answers are the generated response models with the whole
`{status, data, ...}` envelope, so top-level fields such as `pagination` stay reachable. Unknown fields in answers are
ignored. `esims().provision` and `esims().list` return `data` as plain JSON (`Map`/`List`), because its shape depends on
the request.

## Resources and methods

| Resource | Method | HTTP | Returns |
|---|---|---|---|
| `health` | `roamify.health().check()` | `GET /api/health` | `HealthResponse` |
| `esims` | `roamify.esims().listCountries(EsimsListCountriesParams)` | `GET /api/esim/countries` | `EsimCountriesResponse` |
| `esims` | `roamify.esims().listPackages(EsimsListPackagesParams)` | `GET /api/esim/packages` | `EsimPackagesResponse` |
| `esims` | `roamify.esims().listDevices()` | `GET /api/compatible-devices` | `CompatibleDevicesResponse` |
| `esims` | `roamify.esims().provision(ApplyEsimProfileRequest)` | `POST /api/esim/apply` | `ApplyEsimProfileResponse` |
| `esims` | `roamify.esims().get(EsimsGetParams)` | `GET /api/esim` | `EsimResponse` |
| `esims` | `roamify.esims().list(EsimsListParams)` | `GET /api/esims` | `EsimsResponse` |
| `esims` | `roamify.esims().getUsage(EsimsGetUsageParams)` | `GET /api/esim/usage` | `EsimUsageResponse` |
| `esims` | `roamify.esims().getUsageRecords(EsimsGetUsageRecordsParams)` | `GET /api/esim/usage/details` | `EsimUsageDetailsResponse` |
| `esims` | `roamify.esims().listTopUps(EsimsListTopUpsParams)` | `GET /api/esim/topup/packages` | `TopUpPackagesResponse` |
| `esims` | `roamify.esims().listPackageHistory(EsimsListPackageHistoryParams)` | `GET /api/esim/history` | `EsimPackagesHistoryResponse` |
| `esims` | `roamify.esims().sendSms(SendEsimSmsRequest)` | `POST /api/esim/sms` | `SendEsimSmsResponse` |
| `esims` | `roamify.esims().createInstallGuide(CreateEsimLinkRequest)` | `POST /api/esim/link` | `EsimLinkResponse` |
| `esims` | `roamify.esims().listEvents(EsimsListEventsParams)` | `GET /api/esim/events` | `EsimEvents` |
| `orders` | `roamify.orders().create(CreateEsimOrderRequest)` | `POST /api/esim/order` | `EsimOrderResponse` |
| `orders` | `roamify.orders().createInstant(CreateEsimOrderRequest)` | `POST /api/esim/order/instant` | `InstantEsimOrderResponse` |
| `orders` | `roamify.orders().topUp(CreateTopUpOrderRequest)` | `POST /api/esim/order/topup` | `EsimOrderResponse` |
| `orders` | `roamify.orders().get(OrdersGetParams)` | `GET /api/esim/order` | `EsimOrderResponse` |
| `orders` | `roamify.orders().list(OrdersListParams)` | `GET /api/esim/orders` | `EsimOrdersResponse` |
| `balance` | `roamify.balance().get()` | `GET /api/balance` | `BalanceResponse` |
| `vouchers` | `roamify.vouchers().create(CreateVouchersRequest)` | `POST /api/esim/vouchers` | `CreateVouchersResponse` |
| `vouchers` | `roamify.vouchers().list(VouchersListParams)` | `GET /api/esim/vouchers` | `VouchersResponse` |
| `vouchers` | `roamify.vouchers().get(voucherId)` | `GET /api/esim/voucher/{voucherId}` | `VoucherResponse` |
| `vouchers` | `roamify.vouchers().getByCode(code)` | `GET /api/esim/voucher/code/{code}` | `VoucherResponse` |
| `vouchers` | `roamify.vouchers().revoke(voucherId)` | `PUT /api/esim/voucher/{voucherId}/revoke` | `RevokeVoucherResponse` |
| `refunds` | `roamify.refunds().create(CreateRefundRequest)` | `POST /api/refund` | `CreateRefundResponse` |
| `refunds` | `roamify.refunds().createMany(CreateBulkRefundRequest)` | `POST /api/refund/bulk` | `BulkRefundResponse` |
| `refunds` | `roamify.refunds().get(RefundsGetParams)` | `GET /api/refund` | `RefundRequestResponse` |
| `refunds` | `roamify.refunds().list(RefundsListParams)` | `GET /api/refunds` | `RefundRequestsResponse` |
| `refunds` | `roamify.refunds().cancel(refundId)` | `PUT /api/refund/{refundId}/cancel` | `RefundRequestResponse` |
| `insurance` | `roamify.insurance().listCountries(InsuranceListCountriesParams)` | `GET /api/insurance/countries` | `InsuranceCountriesResponse` |
| `insurance` | `roamify.insurance().listPackages(InsuranceListPackagesParams)` | `GET /api/insurance/packages` | `InsurancePackagesResponse` |
| `insurance` | `roamify.insurance().getPackage(InsuranceGetPackageParams)` | `GET /api/insurance/package` | `InsurancePackageResponse` |
| `insurance` | `roamify.insurance().createOrder(CreateInsuranceOrderRequest)` | `POST /api/insurance/order` | `InsuranceOrderResponse` |
| `insurance` | `roamify.insurance().getOrder(InsuranceGetOrderParams)` | `GET /api/insurance/order` | `InsuranceOrderResponse` |
| `insurance` | `roamify.insurance().listOrders(InsuranceListOrdersParams)` | `GET /api/insurance/orders` | `InsuranceOrdersResponse` |
| `insurance` | `roamify.insurance().issuePolicy(ApplyInsuranceRequest)` | `POST /api/insurance/apply` | `InsurancePolicyResponse` |
| `insurance` | `roamify.insurance().getPolicy(InsuranceGetPolicyParams)` | `GET /api/insurance/policy` | `InsurancePolicyResponse` |
| `insurance` | `roamify.insurance().listPolicies(InsuranceListPoliciesParams)` | `GET /api/insurance/policies` | `InsurancePoliciesResponse` |
| `rates` | `roamify.rates().listCurrencies()` | `GET /api/currencies` | `CurrenciesResponse` |
| `rates` | `roamify.rates().get(RatesGetParams)` | `GET /api/rates` | `ExchangeRatesResponse` |
| `affiliate` | `roamify.affiliate().listLinks(partnerSlug, AffiliateListLinksParams)` | `GET /api/esim/{partnerSlug}/packages` | `AffiliatePackagesResponse` |

Every method also has an overload with a trailing `RequestOptions`; body methods also take a `Map<String, ?>`;
methods whose query parameters are all optional also have an overload without them.

## Errors

Every failure is a `com.getroamify.sdk.RoamifyException` (a `RuntimeException`; the class thrown is one of the named
errors below):

| Method | Value |
|---|---|
| `getStatus()` | HTTP status (`Integer`); `null` for a network error (the original error is `getCause()`) |
| `getMessage()` | the body's `message`, else `error`, else the HTTP reason |
| `getErrorCode()` | the API's string code or `null` (refund endpoints send one, for example `REFUND_NOT_ELIGIBLE`) |
| `getBody()` | the parsed JSON body (`Map`/`List`), or the raw text |
| `getHeaders()` | the answer's headers |

The API answers in three forms: `{message, status: "failed"}`, `{message, status, code, ...}` on refunds, and
`{error}` for validation errors and unexpected 500s. An unknown access token answers `404` ("API key not found"). The
instant order's `400` carries a `recovery` object in `getBody()` when the order was created but needs a travel date:
finish it with `esims().provision`.

```java
try {
  roamify.refunds().create(Map.of("productType", "esim", "iccid", iccid, "reason", "NO_CONNECTIVITY"));
} catch (RoamifyException e) {
  if ("REFUND_NOT_ELIGIBLE".equals(e.getErrorCode())) {
    // ...
  }
  System.err.println(e.getStatus() + " " + e.getMessage());
}
```

### Named errors

The exception actually thrown is a subclass of `RoamifyException` chosen by status, so you can catch one case without
reading `getStatus()`. Each one is still a `RoamifyException` with the same methods, in `com.getroamify.sdk`.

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

```java
import com.getroamify.sdk.NotFoundException;
import com.getroamify.sdk.RateLimitException;
import com.getroamify.sdk.RoamifyException;

try {
  roamify.orders().get(new OrdersGetParams().referenceId("order-1001"));
} catch (NotFoundException e) {
  // no order with this referenceId
} catch (RateLimitException e) {
  // wait, then try again (or set maxRetries); Retry-After is in e.getHeaders()
} catch (RoamifyException e) {
  System.err.println(e.getStatus() + " " + e.getMessage());
}
```

Invalid arguments (a missing key, a missing required parameter) throw `IllegalArgumentException`.

## Retries

Off by default. With `maxRetries(n)`, `n > 0`:

- `429` is retried for every method: the API rejects it before the endpoint runs.
- Network errors and `500`, `502`, `503`, `504` are retried only for `GET`.
- Backoff starts at 500 ms and doubles per attempt with full jitter, capped at 30 s. `Retry-After` (seconds or an HTTP
  date) is honoured, capped at 30 s.

A `POST` or `PUT` is never retried after a 5xx or a network error: the first attempt may already have created an order,
a voucher batch or a policy. Send your own `referenceId` instead; after an unclear failure, look the order up with
`roamify.orders().get(new OrdersGetParams().referenceId("order-1001"))` before you create it again (a reused
`referenceId` answers `409`).

## Webhooks

Roamify signs each webhook with `X-Roamify-Signature`: the hex HMAC-SHA256 of the raw request body, keyed with your
webhook secret. Verify the raw body, before decoding it:

```java
import com.getroamify.sdk.Webhooks;

String signature = request.getHeader(Webhooks.WEBHOOK_SIGNATURE_HEADER);
if (!Webhooks.verifySignature(rawBody, signature, System.getenv("ROAMIFY_WEBHOOK_SECRET"))) {
  response.setStatus(401);
  return;
}
```

`rawBody` may be a `String` or `byte[]`. The comparison is constant-time; an empty or missing signature or secret
returns `false`.

## Development

```bash
mvn -q verify
```

`com.getroamify.sdk.api`, `.model` and `.client` are generated by openapi-generator 7.17.0 (`java`, library `native`)
from `../../spec/openapi.json`; regenerate with `scripts/generate.sh java` from the repository root. The client
(`Roamify`, `Transport`, `resources/`, `params/`), `RoamifyException`, `RequestOptions`, `Retry` and `Webhooks` are
hand-written and listed in `.openapi-generator-ignore`. Tests run against a local `com.sun.net.httpserver.HttpServer`
and never call a Roamify host.

## License

MIT
