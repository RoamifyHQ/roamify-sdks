# Changelog

## 0.1.0

First release.

- `RoamifyClient` with every operation of the Roamify partner API (42 operations in 9 resources: `Health`, `Esims`,
  `Orders`, `Balance`, `Vouchers`, `Refunds`, `Insurance`, `ExchangeRates`, `Affiliate`).
- Production and Development environments (Production by default), `BaseUrl` override, `ROAMIFY_API_KEY` default.
- `RoamifyException` with `Status`, `Message`, `ErrorCode`, `Body` and `Headers` for every error form.
- Opt-in retries: `429` for every method; network errors and `5xx` only for `GET`; `Retry-After` honoured.
- `Webhooks.VerifySignature` for the `X-Roamify-Signature` header.
- Models generated with openapi-generator 7.17.0 (`csharp`, `generichost`, System.Text.Json).
