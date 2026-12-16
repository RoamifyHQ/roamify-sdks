# Roamify Go SDK

Go client for the Roamify partner API: eSIM catalog, orders, eSIMs, balance, vouchers, refunds, insurance,
exchange rates and affiliate packages.

> **Not yet published.** No release has been tagged yet; the first will be `sdks/go/v0.1.0`. Until then, use the
> repository directly (for example with a `replace` directive pointing at a checkout).

- Go 1.21 or later, no dependencies outside the standard library.
- Answers are the generated models (`model_*.go`), the whole `{status, data, ...}` envelope.
- Safe for concurrent use: make one client and share it.

## Install

```sh
go get github.com/RoamifyHQ/roamify-sdks/sdks/go@v0.1.0
```

```go
import roamify "github.com/RoamifyHQ/roamify-sdks/sdks/go"
```

The module lives in a subfolder of the `roamify-sdks` repository, so its releases are tagged `sdks/go/vX.Y.Z`.

## Environments

| Environment | Option | Base URL |
|---|---|---|
| Production (default) | `roamify.WithEnvironment(roamify.Production)` | `https://api.getroamify.com` |
| Development | `roamify.WithEnvironment(roamify.Development)` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `roamify.WithBaseURL("http://localhost:4010")` sends
requests to a proxy or a mock server instead, and wins over the environment.

```go
client, err := roamify.New("your-access-token",
	roamify.WithEnvironment(roamify.Development),
	roamify.WithTimeout(30*time.Second), // per request; default 60 s
	roamify.WithMaxRetries(2),           // default 0; see Retries
	roamify.WithHTTPClient(myHTTPClient), // optional: proxy, custom TLS, tests
)
```

`New("")` reads the token from the `ROAMIFY_API_KEY` environment variable and fails with a clear error when it is
not set. The token is the Access Token (called API Key) from the Roamify Partner Portal; every request sends it as
`Authorization: Bearer <token>` and identifies itself as `User-Agent: roamify-go/0.1.0`.

## Quick start

```go
ctx := context.Background()
client, err := roamify.New("") // reads ROAMIFY_API_KEY
if err != nil {
	log.Fatal(err)
}

// 1. Packages for Japan.
packages, err := client.Esims.ListPackages(ctx, &roamify.EsimsListPackagesParams{CountryCode: roamify.PtrString("JP")})
if err != nil {
	log.Fatal(err)
}
destination := packages.GetData().Packages[0]
pkg := destination.Packages[0]
fmt.Println(destination.GetCountryName(), pkg.GetPackageId(), pkg.GetPrice())

// 2. An order with your own referenceId.
order, err := client.Orders.Create(ctx, roamify.CreateEsimOrderRequest{
	Items:       []roamify.OrderItemInput{{PackageId: pkg.GetPackageId(), Quantity: 1}},
	ReferenceId: roamify.PtrString("my-order-1001"),
})
if err != nil {
	log.Fatal(err)
}
fmt.Println(order.Data.GetId(), order.Data.GetStatus())

// 3. Usage of an eSIM.
usage, err := client.Esims.GetUsage(ctx, &roamify.EsimsGetUsageParams{Iccid: "8988000000000000001"})
if err != nil {
	log.Fatal(err)
}
fmt.Println(usage.Data.GetRemainingData(), "of", usage.Data.GetAllowedData())
```

How calls are shaped:

- The first argument is always a `context.Context` (cancellation and deadlines).
- A path parameter comes next, as a string (`client.Vouchers.Get(ctx, "voucher-id")`); it is URL-encoded for you.
- Query parameters are one `*<Resource><Method>Params` struct with the API's names in Go casing. A nil field is not
  sent; use `roamify.PtrString`, `roamify.PtrInt32`, `roamify.PtrFloat64` and `roamify.PtrBool` to set one.
- A request body is the generated request model (`roamify.CreateEsimOrderRequest`, ...).
- Per-call options come last: `roamify.WithRequestTimeout(2*time.Minute)`.
- `client.Esims.Provision` and `client.Esims.List` return `Data` as plain JSON (`interface{}`): one eSIM or a list,
  depending on the request.
- Unknown fields in an answer never fail decoding; they are kept in each model's `AdditionalProperties`.

## Resources and methods

| Resource | Method | HTTP |
|---|---|---|
| `Health` | `Check(ctx)` | `GET /api/health` |
| `Esims` | `ListCountries(ctx, *EsimsListCountriesParams)` | `GET /api/esim/countries` |
| `Esims` | `ListPackages(ctx, *EsimsListPackagesParams)` | `GET /api/esim/packages` |
| `Esims` | `ListDevices(ctx)` | `GET /api/compatible-devices` |
| `Esims` | `Provision(ctx, ApplyEsimProfileRequest)` | `POST /api/esim/apply` |
| `Esims` | `Get(ctx, *EsimsGetParams)` | `GET /api/esim` |
| `Esims` | `List(ctx, *EsimsListParams)` | `GET /api/esims` |
| `Esims` | `GetUsage(ctx, *EsimsGetUsageParams)` | `GET /api/esim/usage` |
| `Esims` | `GetUsageRecords(ctx, *EsimsGetUsageRecordsParams)` | `GET /api/esim/usage/details` |
| `Esims` | `ListTopUps(ctx, *EsimsListTopUpsParams)` | `GET /api/esim/topup/packages` |
| `Esims` | `ListPackageHistory(ctx, *EsimsListPackageHistoryParams)` | `GET /api/esim/history` |
| `Esims` | `SendSms(ctx, SendEsimSmsRequest)` | `POST /api/esim/sms` |
| `Esims` | `CreateInstallGuide(ctx, CreateEsimLinkRequest)` | `POST /api/esim/link` |
| `Esims` | `ListEvents(ctx, *EsimsListEventsParams)` | `GET /api/esim/events` |
| `Orders` | `Create(ctx, CreateEsimOrderRequest)` | `POST /api/esim/order` |
| `Orders` | `CreateInstant(ctx, CreateEsimOrderRequest)` | `POST /api/esim/order/instant` |
| `Orders` | `TopUp(ctx, CreateTopUpOrderRequest)` | `POST /api/esim/order/topup` |
| `Orders` | `Get(ctx, *OrdersGetParams)` | `GET /api/esim/order` |
| `Orders` | `List(ctx, *OrdersListParams)` | `GET /api/esim/orders` |
| `Balance` | `Get(ctx)` | `GET /api/balance` |
| `Vouchers` | `Create(ctx, CreateVouchersRequest)` | `POST /api/esim/vouchers` |
| `Vouchers` | `List(ctx, *VouchersListParams)` | `GET /api/esim/vouchers` |
| `Vouchers` | `Get(ctx, voucherId)` | `GET /api/esim/voucher/{voucherId}` |
| `Vouchers` | `GetByCode(ctx, code)` | `GET /api/esim/voucher/code/{code}` |
| `Vouchers` | `Revoke(ctx, voucherId)` | `PUT /api/esim/voucher/{voucherId}/revoke` |
| `Refunds` | `Create(ctx, CreateRefundRequest)` | `POST /api/refund` |
| `Refunds` | `CreateMany(ctx, CreateBulkRefundRequest)` | `POST /api/refund/bulk` |
| `Refunds` | `Get(ctx, *RefundsGetParams)` | `GET /api/refund` |
| `Refunds` | `List(ctx, *RefundsListParams)` | `GET /api/refunds` |
| `Refunds` | `Cancel(ctx, refundId)` | `PUT /api/refund/{refundId}/cancel` |
| `Insurance` | `ListCountries(ctx, *InsuranceListCountriesParams)` | `GET /api/insurance/countries` |
| `Insurance` | `ListPackages(ctx, *InsuranceListPackagesParams)` | `GET /api/insurance/packages` |
| `Insurance` | `GetPackage(ctx, *InsuranceGetPackageParams)` | `GET /api/insurance/package` |
| `Insurance` | `CreateOrder(ctx, CreateInsuranceOrderRequest)` | `POST /api/insurance/order` |
| `Insurance` | `GetOrder(ctx, *InsuranceGetOrderParams)` | `GET /api/insurance/order` |
| `Insurance` | `ListOrders(ctx, *InsuranceListOrdersParams)` | `GET /api/insurance/orders` |
| `Insurance` | `IssuePolicy(ctx, ApplyInsuranceRequest)` | `POST /api/insurance/apply` |
| `Insurance` | `GetPolicy(ctx, *InsuranceGetPolicyParams)` | `GET /api/insurance/policy` |
| `Insurance` | `ListPolicies(ctx, *InsuranceListPoliciesParams)` | `GET /api/insurance/policies` |
| `Rates` | `ListCurrencies(ctx)` | `GET /api/currencies` |
| `Rates` | `Get(ctx, *RatesGetParams)` | `GET /api/rates` |
| `Affiliate` | `ListLinks(ctx, partnerSlug, *AffiliateListLinksParams)` | `GET /api/esim/{partnerSlug}/packages` |

`Health.Check`, `Esims.ListCountries` and `Insurance.ListCountries` are public endpoints; the token is sent anyway and
ignored there. The field docs on each `...Params` struct come from the API description.

## Errors

Every failed call returns a `*roamify.Error`; read it with `errors.As`:

```go
_, err := client.Refunds.Create(ctx, roamify.CreateRefundRequest{ /* ... */ })
var apiErr *roamify.Error
if errors.As(err, &apiErr) {
	fmt.Println(apiErr.Status)  // HTTP status; 0 when no answer arrived (network error, timeout)
	fmt.Println(apiErr.Message) // body "message", else "error", else the HTTP reason
	fmt.Println(apiErr.Code)    // body "code" (refund endpoints, e.g. REFUND_NOT_ELIGIBLE); "" when none
	fmt.Println(apiErr.Body)    // parsed JSON body (map[string]any), or the raw text
	fmt.Println(apiErr.Headers) // response headers
}
```

The API answers errors in three forms, all read into the same fields: `{"message", "status": "failed"}` (most),
`{"message", "status", "code", ...}` (refunds, with `reasons` or `refundId`), and `{"error"}` (validation errors and
unexpected 500s). An unknown or rotated token answers `404` ("API key not found"). When an instant order's package
needs a travel date, the `400` body carries a `recovery` object (`apiErr.Body.(map[string]any)["recovery"]`): the order
was created, so apply it with a `startDate` rather than ordering again. For a network error, `apiErr.Err` (and
`errors.Unwrap`) is the original error.

### Named errors

To handle one case without reading `Status`, test the error with `errors.Is` and a named error:

```go
_, err := client.Vouchers.Get(ctx, voucherID)
switch {
case errors.Is(err, roamify.ErrNotFound):
	// no such voucher
case errors.Is(err, roamify.ErrRateLimit):
	// slow down, or turn on WithMaxRetries
case errors.Is(err, roamify.ErrConnection):
	// no answer arrived; errors.Is(err, roamify.ErrTimeout) when it timed out
}
```

| Named error | When |
|---|---|
| `ErrBadRequest` | `400` |
| `ErrAuthentication` | `401`; also a `404` whose code is `API_KEY_NOT_FOUND` or whose message contains "api key not found" (any case) |
| `ErrPermissionDenied` | `403` |
| `ErrNotFound` | any other `404` |
| `ErrConflict` | `409` |
| `ErrUnprocessableEntity` | `422` |
| `ErrRateLimit` | `429` |
| `ErrInternalServer` | `500` and above |
| `ErrConnection` | no answer arrived (network error, timeout, cancelled context); `Status` is 0 |
| `ErrTimeout` | the request timed out; also matches `ErrConnection` |

Any other status matches none of them. The error is still a `*roamify.Error` with every field above, so
`errors.As` keeps working.

## Retries

Retries are off by default (`WithMaxRetries(0)`: one attempt). With `WithMaxRetries(n)`, a failed attempt is sent
again up to `n` times:

- `429 Too Many Requests` is retried for every method: the API rejects it before the endpoint runs.
- Network errors and `500`, `502`, `503`, `504` are retried only for `GET`.
- A `POST` or `PUT` is **never** retried on a 5xx or a network error: the first attempt may have gone through, and
  sending it again could create a second order, voucher batch or insurance policy. Give orders a `referenceId`
  instead; when you do not know whether an order went through, look it up with
  `client.Orders.Get(ctx, &roamify.OrdersGetParams{ReferenceId: ...})` before ordering again. A reused `referenceId`
  answers `409`.

The wait is exponential backoff from 500 ms (x2 per retry, full jitter), capped at 30 s. A `Retry-After` header
(seconds or an HTTP date) is honoured, capped at 30 s. The timeout applies to each attempt.

## Webhooks

Roamify signs each webhook with `X-Roamify-Signature`, the hex HMAC-SHA256 of the raw request body with your webhook
secret. Verify it on the raw bytes, before parsing:

```go
func handler(w http.ResponseWriter, r *http.Request) {
	body, _ := io.ReadAll(r.Body)
	if !roamify.Webhooks.VerifySignature(body, r.Header.Get(roamify.WebhookSignatureHeader), os.Getenv("ROAMIFY_WEBHOOK_SECRET")) {
		http.Error(w, "invalid signature", http.StatusUnauthorized)
		return
	}
	// json.Unmarshal(body, &event) ...
	w.WriteHeader(http.StatusOK)
}
```

The comparison is constant-time; an empty signature or secret is rejected. The payload models (for example
`roamify.EsimStatusEvent`, `roamify.RefundEvent`) are generated too.

## Development

The models and the low-level API services (`api_*.go`, `model_*.go`, `client.go`, `configuration.go`, `utils.go`,
`response.go`) are generated from `spec/openapi.json` by `generate.sh` (openapi-generator 7.17.0, `go` generator);
do not edit them. The client (`roamify.go`, `resources.go`, `errors.go`, `retry.go`, `webhooks.go`) and the tests
are hand-written and listed in `.openapi-generator-ignore`.

```sh
../../scripts/generate.sh go   # regenerate
go vet ./... && go test ./...  # no network: tests use httptest servers
```

The routes test reads `spec/names.json` and `spec/openapi.json`, so an operation added there fails until its method
exists in `resources.go`.
