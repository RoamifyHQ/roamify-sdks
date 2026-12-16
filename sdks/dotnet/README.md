# Roamify .NET SDK

Client library for the Roamify partner API: eSIM catalog and orders, eSIM profiles and usage, vouchers,
refunds, travel insurance, exchange rates and affiliate packages.

- NuGet package `Roamify`, version 0.1.0, namespace `Roamify` (models in `Roamify.Model`), targets `net8.0`.
- Models are generated from [`spec/openapi.json`](../../spec/openapi.json) with openapi-generator 7.17.0
  (`csharp`, library `generichost`, System.Text.Json). The client (`RoamifyClient`) is hand-written.

> The package is not published to NuGet yet. Until it is, build it from this folder (`dotnet pack`) or reference the project.

## Install

```bash
dotnet add package Roamify --version 0.1.0
```

From source:

```bash
cd sdks/dotnet
dotnet pack src/Roamify/Roamify.csproj -c Release -o ./artifacts
dotnet add <your project> package Roamify --version 0.1.0 --source ./artifacts
```

## Environments

| `RoamifyEnvironment` | Base URL |
|---|---|
| `Production` (default) | `https://api.getroamify.com` |
| `Development` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `BaseUrl` overrides the environment (a proxy or a mock server).

```csharp
using var roamify = new RoamifyClient(new RoamifyOptions
{
    ApiKey = Environment.GetEnvironmentVariable("ROAMIFY_API_KEY"), // the default when ApiKey is not set
    Environment = RoamifyEnvironment.Development,                  // default: Production
    // BaseUrl = "http://localhost:4010",                          // wins over Environment
    MaxRetries = 2,                                                 // default: 0 (no retries)
    Timeout = TimeSpan.FromSeconds(60),                             // default: 60 s per request
    // HttpMessageHandler = myHandler, or HttpClient = myHttpClient // for proxies and tests
});
```

Every request sends `Authorization: Bearer <apiKey>` and `User-Agent: roamify-dotnet/0.1.0`.
Create one client and reuse it; it is thread-safe. Disposing it releases the HttpClient it created
(a handler or HttpClient you pass in is not disposed).

## Quick start

```csharp
using Roamify;
using Roamify.Model;

using var roamify = new RoamifyClient(new RoamifyOptions
{
    ApiKey = Environment.GetEnvironmentVariable("ROAMIFY_API_KEY"),
});

// 1. eSIM packages for Japan
var catalog = await roamify.Esims.ListPackagesAsync(new EsimsListPackagesQuery { CountryCode = "JP" });
var package = catalog.Data!.Packages![0].Packages![0];
Console.WriteLine($"{package.PackageId}: {package.Package}, {package.Price}");

// 2. Order it. referenceId is your own id for this purchase: store it before you call,
//    and use it to look the order up if you are not sure the call went through.
var order = await roamify.Orders.CreateAsync(
    new CreateEsimOrderRequest(new List<OrderItemInput> { new(package.PackageId!, quantity: 1) })
    {
        ReferenceId = "order-2026-0001",
    });
var esimId = order.Data!.Items![0].EsimId!;

// 3. The eSIM's ICCID, then its usage
var esim = await roamify.Esims.GetAsync(new EsimsGetQuery { EsimId = esimId });
var usage = await roamify.Esims.GetUsageAsync(new EsimsGetUsageQuery { Iccid = esim.Data!.Iccid! });
Console.WriteLine($"{usage.Data!.RemainingData} of {usage.Data.AllowedData} left");
```

## Calls

- Resources are properties of the client; methods are PascalCase with `Async` and take a `CancellationToken`.
- A path parameter is the first argument: `roamify.Vouchers.GetAsync("voucher-id")`.
- Query parameters are one object with the API's names (`new EsimsListPackagesQuery { CountryCode = "JP", Days = 7 }`); unset properties are not sent.
- A request body is the generated model (`CreateEsimOrderRequest`) or a plain `IDictionary<string, object?>`.
- Per-call options come last: `roamify.Balance.GetAsync(ct, new RequestOptions { Timeout = TimeSpan.FromSeconds(120) })`.
- The answer is the whole generated response model (`{status, data, ...}`), so top-level fields such as `Pagination` stay reachable.
  Unknown fields are ignored. `Esims.ProvisionAsync` and `Esims.ListAsync` return `Data` as a `JsonElement`, because its shape depends on the input
  (one eSIM or an array; an array or `{esims}`).

| Resource | Method | HTTP | What it does |
|---|---|---|---|
| `Health` | `CheckAsync()` | `GET /api/health` | Check API health |
| `Esims` | `ListCountriesAsync(query?)` | `GET /api/esim/countries` | Get eSIM supported countries |
|  | `ListPackagesAsync(query?)` | `GET /api/esim/packages` | Get eSIM packages |
|  | `ListDevicesAsync()` | `GET /api/compatible-devices` | Get eSIM compatible devices |
|  | `ProvisionAsync(body)` | `POST /api/esim/apply` | Provision an eSIM profile |
|  | `GetAsync(query?)` | `GET /api/esim` | Get eSIM by ICCID or eSIM ID |
|  | `ListAsync(query?)` | `GET /api/esims` | Get eSIMs list |
|  | `GetUsageAsync(query)` | `GET /api/esim/usage` | Get eSIM usage |
|  | `GetUsageRecordsAsync(query)` | `GET /api/esim/usage/details` | Get eSIM usage details |
|  | `ListTopUpsAsync(query)` | `GET /api/esim/topup/packages` | Get eSIM compatible top-ups |
|  | `ListPackageHistoryAsync(query)` | `GET /api/esim/history` | Get eSIM packages history |
|  | `SendSmsAsync(body)` | `POST /api/esim/sms` | Send SMS |
|  | `CreateInstallGuideAsync(body)` | `POST /api/esim/link` | Create a hosted installation guide link |
|  | `ListEventsAsync(query?)` | `GET /api/esim/events` | Get eSIM events |
| `Orders` | `CreateAsync(body)` | `POST /api/esim/order` | Create eSIM order |
|  | `CreateInstantAsync(body)` | `POST /api/esim/order/instant` | Create instant eSIM order |
|  | `TopUpAsync(body)` | `POST /api/esim/order/topup` | Create top-up order |
|  | `GetAsync(query?)` | `GET /api/esim/order` | Get eSIM order |
|  | `ListAsync(query?)` | `GET /api/esim/orders` | Get eSIM orders |
| `Balance` | `GetAsync()` | `GET /api/balance` | Get account balance |
| `Vouchers` | `CreateAsync(body)` | `POST /api/esim/vouchers` | Create vouchers |
|  | `ListAsync(query?)` | `GET /api/esim/vouchers` | Get vouchers |
|  | `GetAsync(voucherId)` | `GET /api/esim/voucher/{voucherId}` | Get voucher |
|  | `GetByCodeAsync(code)` | `GET /api/esim/voucher/code/{code}` | Get voucher by code |
|  | `RevokeAsync(voucherId)` | `PUT /api/esim/voucher/{voucherId}/revoke` | Revoke voucher |
| `Refunds` | `CreateAsync(body)` | `POST /api/refund` | Create a refund request |
|  | `CreateManyAsync(body)` | `POST /api/refund/bulk` | Create refund requests in bulk |
|  | `GetAsync(query?)` | `GET /api/refund` | Get a refund request |
|  | `ListAsync(query?)` | `GET /api/refunds` | List refund requests |
|  | `CancelAsync(refundId)` | `PUT /api/refund/{refundId}/cancel` | Cancel a refund request |
| `Insurance` | `ListCountriesAsync(query?)` | `GET /api/insurance/countries` | Get insurance countries |
|  | `ListPackagesAsync(query?)` | `GET /api/insurance/packages` | Get insurance packages |
|  | `GetPackageAsync(query)` | `GET /api/insurance/package` | Get a single insurance package |
|  | `CreateOrderAsync(body)` | `POST /api/insurance/order` | Create insurance order |
|  | `GetOrderAsync(query?)` | `GET /api/insurance/order` | Get insurance order |
|  | `ListOrdersAsync(query?)` | `GET /api/insurance/orders` | Get insurance orders |
|  | `IssuePolicyAsync(body)` | `POST /api/insurance/apply` | Issue a reserved insurance policy to a named traveller |
|  | `GetPolicyAsync(query)` | `GET /api/insurance/policy` | Get insurance policy |
|  | `ListPoliciesAsync(query?)` | `GET /api/insurance/policies` | Get insurance policies |
| `Rates` | `ListCurrenciesAsync()` | `GET /api/currencies` | Get supported currencies |
|  | `GetAsync(query?)` | `GET /api/rates` | Get exchange rates |
| `Affiliate` | `ListLinksAsync(partnerSlug, query?)` | `GET /api/esim/{partnerSlug}/packages` | List packages with your affiliate referral links |

## Errors

Every non-2xx answer throws `RoamifyException`:

| Property | Value |
|---|---|
| `Status` | HTTP status (`int?`); null for a network error or a timeout, with the original error in `InnerException` |
| `Message` | the body's `message`, else its `error`, else the HTTP reason |
| `ErrorCode` | the body's `code` (refund endpoints, e.g. `REFUND_NOT_ELIGIBLE`), else null |
| `Body` | the parsed body as a `JsonElement` (also `BodyJson`), or the raw text |
| `Headers` | response headers, case-insensitive |

The API answers errors in three forms: `{message, status: "failed"}`, `{message, status, code, ...}` on refund endpoints,
and `{error}` for validation errors and unexpected 500s. An unknown access token answers `404` ("API key not found").
When an instant order needs a travel date, its `400` carries a `recovery` object in `Body`.

The exception actually thrown is a subclass of `RoamifyException` chosen by status, so you can catch one case without
reading `Status`. Each one still has every property above.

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
| `ApiConnectionException` | no answer arrived (network error); `Status` is null |
| `ApiTimeoutException` | the request timed out; a subclass of `ApiConnectionException` |

Any other status throws `RoamifyException` itself. Cancelling through your own `CancellationToken` still throws
`OperationCanceledException`.

```csharp
try
{
    var order = await roamify.Orders.GetAsync(new OrdersGetQuery { ReferenceId = "my-ref-1" });
}
catch (NotFoundException)
{
    // no order with that referenceId yet: safe to place it
}
catch (RateLimitException e)
{
    // too many requests; e.Headers may carry Retry-After (or set MaxRetries to retry automatically)
    Console.WriteLine($"Rate limited: {e.Message}");
}
catch (ApiTimeoutException)
{
    // no answer in time; the request may still have reached the API
}
```

```csharp
try
{
    await roamify.Refunds.CreateAsync(new Dictionary<string, object?>
    {
        ["productType"] = "esim", ["iccid"] = "8988000000000000001", ["reason"] = "OTHER", ["notes"] = "Trip cancelled",
    });
}
catch (RoamifyException e) when (e.ErrorCode == "REFUND_NOT_ELIGIBLE")
{
    Console.WriteLine(e.BodyJson?.GetProperty("reasons"));
}
```

## Retries

Off by default (`MaxRetries = 0`: one attempt). With `MaxRetries > 0`:

- `429` is retried for every method (the API rejects it before the endpoint runs);
- network errors and `500`, `502`, `503`, `504` are retried only for `GET`;
- the wait is exponential from 500 ms (x2 per attempt, full jitter), capped at 30 s; a `Retry-After` header
  (seconds or HTTP date) is honoured, capped at 30 s.

A `POST` or `PUT` is never retried after a 5xx or a network error: the request may have reached the API, and
repeating it could create a second order, voucher batch or insurance policy. Send a `referenceId` with every order
instead, and after an unclear failure look the order up with `Orders.GetAsync(new OrdersGetQuery { ReferenceId = ... })`
before you try again (a repeated `referenceId` answers `409`).

## Webhooks

```csharp
// ASP.NET Core: read the raw body before any JSON parsing
using var reader = new StreamReader(Request.Body);
string rawBody = await reader.ReadToEndAsync();
string? signature = Request.Headers[Webhooks.SignatureHeader]; // "X-Roamify-Signature"

if (!Webhooks.VerifySignature(rawBody, signature, webhookSecret))
{
    return Unauthorized();
}
```

The signature is the hex HMAC-SHA256 of the raw body with your webhook secret; it is compared in constant time.
An empty signature or secret returns false.

## Development

```bash
cd sdks/dotnet
dotnet test Roamify.sln                # unit tests, no network
dotnet pack src/Roamify/Roamify.csproj -c Release
../../scripts/generate.sh dotnet       # regenerate the models from spec/openapi.json
```

`generate.sh` holds the exact generator command. Files listed in `.openapi-generator-ignore` (the client,
resources, project files, tests, docs) are hand-written; everything under `src/Roamify/Model` and `src/Roamify/Client`
is generated and must not be edited by hand.
