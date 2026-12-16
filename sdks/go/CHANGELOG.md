# Changelog

All notable changes to the Roamify Go SDK. Releases are tagged `sdks/go/vX.Y.Z`.

## 0.2.0 (2026-12-16)

No changes in this SDK; released to keep every SDK on the same version.

## 0.1.0

First release.

- `roamify.New(apiKey, opts...)` with `WithEnvironment` (`Production`, the default, or `Development`),
  `WithBaseURL`, `WithMaxRetries`, `WithTimeout` (60 s default) and `WithHTTPClient`; the key falls back to
  `ROAMIFY_API_KEY`.
- All 42 operations of the partner API as resource methods: `Health`, `Esims`, `Orders`, `Balance`, `Vouchers`,
  `Refunds`, `Insurance`, `Rates`, `Affiliate`. Answers are the generated models.
- `*roamify.Error` for every failure (status, message, code, body, headers, cause).
- Named errors for `errors.Is`: `ErrBadRequest`, `ErrAuthentication` (401, and the 404 "API key not found"),
  `ErrPermissionDenied`, `ErrNotFound`, `ErrConflict`, `ErrUnprocessableEntity`, `ErrRateLimit`, `ErrInternalServer`,
  `ErrConnection` and `ErrTimeout` (which also matches `ErrConnection`); the error stays a `*roamify.Error`.
- Opt-in retries: 429 for every method; network errors and 500/502/503/504 for GET only; backoff from 500 ms with
  full jitter, `Retry-After` honoured, both capped at 30 s.
- `roamify.Webhooks.VerifySignature` for the `X-Roamify-Signature` header.
- Generated with openapi-generator 7.17.0 from `spec/openapi.json`.
