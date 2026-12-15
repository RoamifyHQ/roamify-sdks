# Changelog

## 0.1.0

First release.

- `com.getroamify.sdk.Roamify` client (builder) with the `health()`, `esims()`, `orders()`, `balance()`, `vouchers()`,
  `refunds()`, `insurance()`, `exchangeRates()` and `affiliate()` resources (42 operations), and one parameter object
  per call with query parameters.
- Production (default) and development environments, `baseUrl` override, bearer auth, `timeout`, custom `HttpClient`.
- `RoamifyException` with status, message, error code, body and headers.
- Opt-in retries (`maxRetries`): 429 for every method; network errors and 5xx for GET only; `Retry-After` honoured.
- `Webhooks.verifySignature()` for `X-Roamify-Signature`.
- Models and API classes generated with openapi-generator 7.17.0 (`java`, library `native`).
