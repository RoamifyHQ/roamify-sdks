# Changelog

## 0.2.0 (2026-12-16)

No changes in this SDK; released to keep every SDK on the same version.

## 0.1.0

First release of `@roamify/sdk`.

- `Roamify` client with the resources `health`, `esims`, `orders`, `balance`, `vouchers`, `refunds`, `insurance`,
  `rates` and `affiliate`, covering the 42 operations of the partner API.
- Production (default) and Development environments, `baseUrl` override, `ROAMIFY_API_KEY` default.
- Bearer auth and `User-Agent: roamify-typescript/0.1.0` on every request.
- One error type, `RoamifyError` (`status`, `message`, `code`, `body`, `headers`).
- Named errors, subclasses of `RoamifyError` chosen by status: `BadRequestError`, `AuthenticationError`,
  `PermissionDeniedError`, `NotFoundError`, `ConflictError`, `UnprocessableEntityError`, `RateLimitError`,
  `InternalServerError`, `APIConnectionError` and `APITimeoutError`.
- Opt-in retries (`maxRetries`): `429` on every method; network errors and `5xx` on `GET` only.
- Per-request timeout (default 60 s) and `AbortSignal` support.
- `Webhooks.verifySignature` for `X-Roamify-Signature`.
- ESM and CommonJS builds with type declarations; generated models exported as types.
