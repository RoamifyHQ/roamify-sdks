# Changelog

## 0.1.0

First release.

- `Roamify\Roamify` client with the `health`, `esims`, `orders`, `balance`, `vouchers`, `refunds`, `insurance`,
  `exchangeRates` and `affiliate` resources (42 operations).
- Production (default) and development environments, `baseUrl` override, bearer auth, `timeout`, custom Guzzle handler.
- `Roamify\RoamifyException` with status, message, error code, body and headers.
- Opt-in retries (`maxRetries`): 429 for every method; network errors and 5xx for GET only; `Retry-After` honoured.
- `Roamify\Webhooks::verifySignature()` for `X-Roamify-Signature`.
- Models and request builders generated with openapi-generator 7.17.0.
