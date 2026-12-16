# Changelog

All notable changes to the `roamify` gem.

## 0.2.0 (2026-12-16)

No changes in this SDK; released to keep every SDK on the same version.

## 0.1.0

First release.

- `Roamify::Client.new(api_key:, environment: :production, base_url:, max_retries: 0, timeout: 60, transport:)`;
  the key falls back to `ROAMIFY_API_KEY`. Environments: `:production` (default) and `:development`.
- All 42 operations of the partner API as resource methods: `health`, `esims`, `orders`, `balance`, `vouchers`,
  `refunds`, `insurance`, `rates`, `affiliate`, with snake_case keyword arguments for query parameters.
  Answers are the generated models.
- `Roamify::Error` for every failure (status, message, code, body, headers, cause).
- Named errors, all subclasses of `Roamify::Error` chosen by status: `BadRequestError`, `AuthenticationError` (401,
  and the 404 "API key not found"), `PermissionDeniedError`, `NotFoundError`, `ConflictError`,
  `UnprocessableEntityError`, `RateLimitError`, `InternalServerError`, `APIConnectionError` and `APITimeoutError`
  (a subclass of `APIConnectionError`).
- Opt-in retries: 429 for every method; network errors and 500/502/503/504 for GET only; backoff from 500 ms with
  full jitter, `Retry-After` honoured, both capped at 30 s.
- `Roamify::Webhooks.verify_signature` for the `X-Roamify-Signature` header.
- No runtime dependencies (Net::HTTP). Models generated with openapi-generator 7.17.0 from `spec/openapi.json`.
