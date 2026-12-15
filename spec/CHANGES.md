# Corrected Roamify partner API spec: changes

 (develop) `public/openapi.json`. Checked against the API implementation and the guide pages.
Output: `spec/openapi.json`, built by `scripts/build_spec.py` from `spec/openapi.source.json`.
Validation: `openapi-generator-cli validate` passes. The only warnings are the six webhook payload models, which no operation uses.


## Global changes

- **OpenAPI 3.1.0 to 3.0.3.** `type: [X, "null"]` (21 places) became `type: X` plus `nullable: true`. Schema-level `examples` arrays became `example`. The 3.1-only `webhooks` block moved to `x-webhooks`; its payload schemas stay in `components` so models still generate.
- **Unchanged:** all 42 operationIds and tags, and the two servers (Production `https://api.getroamify.com`, Development `https://api-dev.getroamify.com`). No routes were added.
- **Shared `ErrorResponse`** `{message, status, code, error}`, all optional. It covers the usual form `{message, status: "failed"}` and the validation/unexpected-error form `{error}`.
- **`components/responses` rewritten with content.** Responses: BadRequest, Unauthorized, Forbidden, NotFound, Conflict, UnprocessableEntity, TooManyRequests, InternalServerError, BadGateway, ServiceUnavailable, plus `Refund*` variants that use `RefundError`.
- **Error codes on every authenticated op:** 401, 403, 404 (unknown token or resource), 429 and 500. Ops with validation also get 400.
- **Every request and response body is a named PascalCase schema.** Each response has its own `{status, data}` envelope, for example `EsimOrderResponse` and `RefundRequestResponse`. Inline sub-objects became named schemas, for example `EsimDataInfo`, `TopUpPackageCall`, `RefundTransaction`, `InsuranceInsurer` and `InsurancePolicyCoverage`.
- **Generator safety:**
  - **Enums only on inputs.** Response `status`, `reason` and `code` fields are plain strings, with their known values listed in the description, so a new value can't break deserialization.
  - **Removed `oneOf`/`anyOf` that held only `required` lists.** These were on createEsimLink, CreateRefundRequest and BulkRefundEntry. The "exactly one of" rule is now in the descriptions.
  - **Pass-through fields are `nullable`.** These are fields the API passes through from its data store or an upstream service without a default.
  - **Integers.** Only where the code guarantees integers: pagination, counts, quantity, `index`, `duplicateOf` and `limit`.
  - **Removed the unused `InsurancePolicyStatus` enum.** Its constants collided with `RefundStatus` in the Go client, which then failed to build.

## Per operation

### Health and catalog

- **getHealth**
  - 200 now `HealthResponse` `{status, data: date-time}`. Before it had no content.
  - `security: []` kept.
- **getEsimCountries**
  - 200 now `EsimCountriesResponse` → `{countries: [EsimCountry]}`.
  - `security: []` kept. 400 and 500 added.
- **getEsimPackages**
  - `page` and `pageSize` are now integers; they were strings defaulting to "50". `pageSize` is now limited to 1..250, default 50.
  - Added the undocumented `code` query (coverage filter on `signals[].code`).
  - `days` is now an integer.
  - 200 now `EsimPackagesResponse`; `pagination` stays at the top level.
  - `EsimPackage` gained `isRefundable`, `apnUsername`, `apnPassword`, `ipBreakout`, `withTopUp`, `socials` (`EsimPackageSocials` / `SocialAppAvailability`) and `requirements` (`PackageRequirements.travelDate`). `notes` is now `string[]`.
- **getCompatibleDevices**
  - 200 now `CompatibleDevicesResponse`. Device fields are nullable.

### eSIM orders

- **createEsimOrder**
  - Body is now `CreateEsimOrderRequest` (`items[] {packageId, quantity int ≥1}`, `referenceId`). It says that `startDate` is rejected.
  - 200 now `EsimOrderResponse`. 409 added (balance, duplicate `referenceId`).
- **getEsimOrder**
  - The descriptions now say to send exactly one of `orderId` or `referenceId`.
  - `EsimOrder.referenceId` is documented as present only on create, top-up and `referenceId` lookups.
- **createTopUpOrder**
  - Body is now `CreateTopUpOrderRequest` `{iccid, packageId, referenceId}`. 409 added.
  - The description notes the 500 "eSIM topup is unavailable".
- **createInstantEsimOrder**
  - Body is the same `CreateEsimOrderRequest`; the API rejects `startDate`.
  - 200 now `InstantEsimOrderResponse`.
  - 400 now `InstantEsimOrderError` = `ErrorResponse` + `recovery {orderId, referenceId, hint}`. This is sent when the package needs a travel date.
- **listEsimOrders**
  - Removed the `referenceId` query. The API accepts only `status` and `limit`, so it would answer 400.
  - `limit` is now an integer.
  - 200 now `EsimOrdersResponse`.

### eSIMs

- **applyEsimProfile**
  - Body is now `ApplyEsimProfileRequest`. `esimId` is no longer required: send exactly one of `esimId` or `referenceId`.
  - `startDate` is `format: date` (YYYY-MM-DD).
  - 200 `data` is `oneOf [Esim, Esim[]]`: one eSIM for `esimId`, an array for `referenceId`.
  - The description notes the 500 cases.
- **`Esim` model** (shared by apply, getEsim and listEsims)
  - Added `esim.status`, `requirements` and `notes: string[]`.
  - `data`, `call` and `sms` became named schemas.
  - Pass-through fields are now nullable.
- **getEsimUsage / getEsimUsageDetails**
  - Responses are wrapped (`EsimUsageResponse`, `EsimUsageDetailsResponse`).
  - Added `EsimDataUsage {date, usage, location}`.
  - Fields are nullable.
- **getTopUpPackages**
  - `TopUpPackage` gained `withTopUp`, `requirements` and `notes`. Its `data`, `call` and `sms` became named schemas.
  - `days` is now an integer.
- **getEsimPackagesHistory**
  - 200 now `EsimPackagesHistoryResponse` (`OrderItem[]`, matching the guide). See "Unsettled".
- **getEsim**
  - The description now says to send exactly one of `iccid` or `esimId`.
  - 200 now `EsimResponse`.
- **listEsims**
  - 200 `data` is `oneOf [Esim[], EsimsByReferenceData {esims}]`. The object form is returned when `referenceId` is sent; an unknown `referenceId` answers 404.
  - `limit` is now an integer.
- **sendEsimSms**
  - Body is now `SendEsimSmsRequest`.
  - 200 now `SendEsimSmsResponse {status, message}`; before it had no content.
  - 422 and 502 added.
- **createEsimLink**
  - Body is now `CreateEsimLinkRequest`, with the `anyOf` removed. Send exactly one of `iccid` or `esimId` (`xor`).
  - 200 now `EsimLinkResponse`.
- **getEsimEvents**
  - Exactly one of `iccid`, `esimId` or `referenceId` (`xor`).
  - `EsimEvents` covers both bodies the API sends: the unwrapped body, and `{status, message: "No events found", data: []}` when there are no events.
  - Added `locations` items (`EsimLocation`).

### Account

- **getBalance**
  - 200 now `BalanceResponse`.

### Vouchers


- **createVouchers**
  - Body is now `CreateVouchersRequest`.
  - 201 now `CreateVouchersResponse` → `CreateVouchersData`; its counts are integers.
  - Errors now have bodies: 400, 403 (feature not enabled), 409 and 503.
- **listVouchers**
  - 200 now `VouchersResponse` → `VouchersData`. `limit` is now an integer.
- **getVoucher / getVoucherByCode**
  - 200 now `VoucherResponse`.
  - `Voucher.status` is now a plain string. `redeemedAt` is nullable.
- **revokeVoucher**
  - 200 now `RevokeVoucherResponse` → `RevokedVoucher`. 409 added.

### Refunds


- **All refund ops**
  - 200/201 bodies are now wrapped in `{status, data}`; they were unwrapped before.
  - Errors now use `RefundError`, including the auth errors with `code` UNAUTHORIZED, API_KEY_NOT_FOUND, API_KEY_FORBIDDEN and API_KEY_USAGE_EXCEEDED.
  - `RefundError.reasons` is now `RefundIssue[] {code, message}`; it was `string[]`.
  - `code` is now a plain string; it was an enum.
- **createRefundRequest**
  - Body `oneOf` removed. 201 now `CreateRefundResponse {status, message, data: CreatedRefundRequest}`, where `CreatedRefundRequest` is `RefundRequest` plus `tracking`.
- **getRefundRequest**
  - Exactly one of `refundId`, `esimId` or `iccid`.
- **createBulkRefundRequests**
  - Body is now `CreateBulkRefundRequest`. 200 is `BulkRefundResponse` → `BulkRefundData {summary, results}`.
  - `BulkRefundResult.error` is now `BulkRefundError`.
- **listRefundRequests**
  - `limit` is now an integer, 1..100. `nextCursor` is nullable.
  - Send at most one of `esimId` or `iccid`.
- **cancelRefundRequest**
  - 200 now `RefundRequestResponse`.
- **`RefundRequest` model**
  - `item`, `transaction` (nullable) and `history[]` are now named schemas.
  - `rejectionReason` is a plain string; its known values are documented.

### Insurance

- **getInsuranceCountries**
  - Wrapped as `InsuranceCountriesResponse`. `security: []` kept.
- **getInsurancePackages / getInsurancePackage**
  - Wrapped responses.
  - `InsuranceProduct` gained `description`. Its string-array fields now declare `items`.
- **createInsuranceOrder**
  - Body is now `CreateInsuranceOrderRequest`; `packageId` has the pattern `^insurance-`. 409 added.
- **getInsuranceOrder / listInsuranceOrders**
  - `xor` noted on getInsuranceOrder. `limit` is now an integer. Wrapped responses.
- **applyInsurance**
  - `insurer` was extracted as `InsuranceInsurer`.
  - 200 now `InsurancePolicyResponse`. 409 and 502 added.
- **getInsurancePolicy / listInsurancePolicies**
  - Wrapped responses.
  - `policy` is now the nullable `InsurancePolicyDocument`. `coverage` is now `InsurancePolicyCoverage`.
  - The `status` filter is a plain string.

### Exchange rates



- **getCurrencies**
  - 200 now `CurrenciesResponse` → `Currency[]`; before it had no content.
- **getExchangeRates**
  - `source` and `target` are now optional and accept comma-separated lists.
  - `datetime`, `from` and `to` accept ISO 8601 or Unix seconds.
  - 200 now `ExchangeRatesResponse` → `ExchangeRate[] {source, target, rate, datetime}`; before it had no content.

### Affiliate

- **getAffiliatePackages** (`/api/esim/{partnerSlug}/packages`)
  - Added the query params the API accepts: `countryCode`, `country` (an alias of `countryCode`), `code`, `geography`, `days`, `gbs`, `isUnlimited` and `packageId`.
  - 200 now `AffiliatePackagesResponse`.
  - `AffiliatePackage` gained `planLink`, `prices` (a map of currency to number), `withThrottle`, `throttle`, and `sms`/`call` labels.

## Notes

- **SDK-only change:** `data` of `applyEsimProfile` (one eSIM or an array) and `listEsims` (an array, or `{esims}` with `referenceId`) is untyped in `spec/openapi.json`, so every SDK returns it as plain JSON instead of failing on one of the two shapes.
- **`EsimEvents`** is one model for both bodies the API sends (events found, or `{status, message, data: []}` when there are none). Check `events`.
- **Nullable fields** are marked from reading the implementation. If a field comes back `null` where the spec does not allow it, fix it in `scripts/build_spec.py` and regenerate.
- **Timestamps** stay `number` (Unix seconds). The Go SDK maps `number` to `float64` so they are not rounded.
