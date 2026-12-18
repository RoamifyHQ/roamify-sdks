# Changelog

## Unreleased

- Install from Maven Central (`com.getroamify:roamify-sdk`) with Maven or Gradle.

## 0.2.0 (2026-12-16)

No changes in this SDK; released to keep every SDK on the same version.

## 0.1.0

First release.

- `com.getroamify.sdk.Roamify` client (builder) with the `health()`, `esims()`, `orders()`, `balance()`, `vouchers()`,
  `refunds()`, `insurance()`, `rates()` and `affiliate()` resources (42 operations), and one parameter object
  per call with query parameters.
- Production (default) and development environments, `baseUrl` override, bearer auth, `timeout`, custom `HttpClient`.
- `RoamifyException` with status, message, error code, body and headers.
- Named errors, subclasses of `RoamifyException` chosen by status: `BadRequestException`, `AuthenticationException`
  (also a 404 "API key not found"), `PermissionDeniedException`, `NotFoundException`, `ConflictException`,
  `UnprocessableEntityException`, `RateLimitException`, `InternalServerException`, `ApiConnectionException` and
  `ApiTimeoutException`.
- Opt-in retries (`maxRetries`): 429 for every method; network errors and 5xx for GET only; `Retry-After` honoured.
- `Webhooks.verifySignature()` for `X-Roamify-Signature`.
- Models and API classes generated with openapi-generator 7.17.0 (`java`, library `native`).
