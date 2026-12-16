# Roamify SDKs: how this repository works

Official client libraries for the Roamify partner API (eSIMs, orders, vouchers, refunds, insurance,
exchange rates, affiliate packages). Eight languages, one spec, one set of names.

## Layout

```
spec/openapi.source.json   copy of public/openapi.json from RoamifyHQ/roamify-docs (do not edit)
spec/openapi.json          generator input, built by scripts/build_spec.py (do not edit by hand)
spec/CHANGES.md            every difference between the two (checked against the API implementation)
spec/names.json            resource and method name for every operationId
scripts/build_spec.py      openapi.source.json -> openapi.json
scripts/generate.sh        regenerates every SDK (runs sdks/<lang>/generate.sh)
scripts/version.py         shows, checks or sets the one version of every SDK, wherever it appears
scripts/release.sh         releases every SDK at one version (PUBLISHING.md)
sdks/<lang>/               one SDK per language: generated code + hand-written client
sdks/<lang>/generate.sh    the exact openapi-generator command for that language
.github/workflows/         one CI workflow per language (build, lint where cheap, unit tests);
                           release.yml publishes every SDK, release-dart.yml the Dart one
```

Generator: openapi-generator-cli 7.17.0 (`OPENAPI_GENERATOR_JAR` points at the jar; `scripts/generate.sh`
downloads it to `.cache/` when unset). Hand-written files are listed in each SDK's
`.openapi-generator-ignore`, so regenerating never overwrites them. Generated files keep the generator's
"do not edit" header. Never edit a generated file by hand: change the spec or the generator options.
The one exception is the version: `scripts/version.py set` changes it in the generator options and in
the few generated lines that carry it, exactly as a regeneration would.

## The client contract (every language)

1. **Entry point.** One client class per language, named `Roamify` (or `RoamifyClient` where the language
   makes `Roamify` the package/namespace name). It holds one resource object per key of
   `spec/names.json` (`health`, `esims`, `orders`, `balance`, `vouchers`, `refunds`, `insurance`,
   `rates`, `affiliate`), each with the methods listed there and nothing else. Names follow the
   language: camelCase (TypeScript, Java, Dart, PHP), snake_case (Python, Ruby: `rates`,
   `list_top_ups`), PascalCase (Go: `client.Rates.ListCurrencies(ctx, ...)`; .NET:
   `client.Rates.ListCurrenciesAsync(...)`).
2. **Options.**
   - `apiKey`: the Partner Portal access token. Default: the `ROAMIFY_API_KEY` environment variable.
     Missing key: the constructor fails with a clear message.
   - `environment`: `production` (default) or `development`.
     Production = `https://api.getroamify.com`, Development = `https://api-dev.getroamify.com`.
     An access token works only in the environment that issued it.
   - `baseUrl`: optional override (for a proxy or a mock server); wins over `environment`.
   - `maxRetries`: default `0` (no retries). See Retries.
   - `timeout`: per-request timeout, default 60 seconds (instant orders can take a while).
   - Where the language has a usual way to inject an HTTP client/handler (for tests and proxies), accept it.
3. **Auth.** Every request sends `Authorization: Bearer <apiKey>`, also on the three public endpoints
   (the API ignores it there). Every request sends `User-Agent: roamify-<lang>/<version>`.
4. **Calls.** A path parameter is the first positional argument. Query parameters are one
   object/dict/named arguments with the API's own names (idiomatic casing allowed in Python/Ruby
   keyword arguments, mapped back to the API names). A request body is passed as the generated model
   or as a plain map/dict/hash/array. Per-call options (timeout) come last where cheap to support.
5. **Answers.** The generated response model (the whole `{status, data, ...}` envelope; nothing is
   unwrapped, so top-level fields like `pagination` stay reachable). Unknown fields in responses must
   never fail decoding. `esims.provision` and `esims.list` return `data` as plain JSON (see build_spec.py).
6. **Errors.** Any non-2xx answer raises/returns one error type, `RoamifyError` (Go: `*roamify.Error`,
   .NET/PHP/Dart: `RoamifyException`), carrying:
   - `status` (HTTP status; null/0 for network errors, with the original error as cause),
   - `message` (from `message`, else `error`, else the HTTP reason),
   - `code` (string or null; the refund endpoints send one, e.g. `REFUND_NOT_ELIGIBLE`),
   - `body` (the parsed JSON body, or raw text), and `headers` where cheap.
   The API's three error forms: `{message, status: "failed"}`, `{message, status, code, ...}` on refunds,
   and `{error}` for validation errors and unexpected 500s. An unknown access token answers `404`
   ("API key not found"). The instant order's `400` carries a `recovery` object in `body`.

   **Named errors.** The error actually raised is a subclass of the base error, chosen by status, so
   callers can catch one case without reading `status`. Every one is still the base error with the same
   fields. Names (TS/Python/Ruby use `...Error`; Java/.NET/PHP/Dart use `...Exception`, e.g.
   `NotFoundException`, `ApiConnectionException`):

   | Name | When |
   |---|---|
   | `BadRequestError` | `400` |
   | `AuthenticationError` | `401`; also a `404` whose `code` is `API_KEY_NOT_FOUND` or whose message contains "api key not found" (any case) |
   | `PermissionDeniedError` | `403` |
   | `NotFoundError` | any other `404` |
   | `ConflictError` | `409` |
   | `UnprocessableEntityError` | `422` |
   | `RateLimitError` | `429` |
   | `InternalServerError` | `500` and above |
   | `APIConnectionError` | no answer arrived (network error); `status` null/0 |
   | `APITimeoutError` | the request timed out; a subclass of `APIConnectionError` |

   Any other status raises the base error itself. Go has no subclasses: `*roamify.Error` stays the one
   type, and its `Is` method matches the sentinels `ErrBadRequest`, `ErrAuthentication`,
   `ErrPermissionDenied`, `ErrNotFound`, `ErrConflict`, `ErrUnprocessableEntity`, `ErrRateLimit`,
   `ErrInternalServer`, `ErrConnection` and `ErrTimeout` (a timeout also matches `ErrConnection`), so
   `errors.Is(err, roamify.ErrNotFound)` works.
7. **Retries (opt-in).** With `maxRetries > 0`: retry `429` for every method (the API rejects it before
   the endpoint runs); retry network errors and `500`, `502`, `503`, `504` only for `GET`. Never retry a
   `POST`/`PUT` on a 5xx or a network error: it can create a second order, voucher batch or policy.
   Exponential backoff from 500 ms (x2 per attempt, full jitter), capped at 30 s; honour `Retry-After`
   (seconds or HTTP date) when present, capped at 30 s.
8. **Webhooks.** A static helper verifies `X-Roamify-Signature`: hex HMAC-SHA256 of the raw request
   body with the webhook secret, compared in constant time (case-insensitive hex, surrounding whitespace
   trimmed). Name: `Webhooks.verifySignature(rawBody, signature, secret) -> bool` (language casing),
   plus `WEBHOOK_SIGNATURE_HEADER = "X-Roamify-Signature"`. Empty/missing signature or secret -> false.
   Shared test vector (every SDK checks it): secret `whsec_test`, raw body
   `{"event":"esim.status","iccid":"8988000000000000001"}`, signature
   `5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973`. Also check a mismatch, an uppercase-hex match, and a one-byte body change.
9. **Version.** One version for every SDK, released together with `scripts/release.sh X.Y.Z`
   (PUBLISHING.md). Don't change it by hand: `scripts/version.py set` writes it everywhere its `PLACES`
   table lists (package files, version constants, generator options, the generated lines that carry
   it, tests, READMEs). Anything new that spells out the version goes into `PLACES`, or the next
   release leaves it behind; in a test, prefer building the expected value from the version constant.
   Release notes go under `## Unreleased` at the top of each SDK's `CHANGELOG.md`.

## Tests (every language, no network)

Unit tests run against a local fake transport or a local HTTP server, never against a Roamify host:
- environment selection (both URLs, the default, `baseUrl` override, unknown environment rejected);
- auth and User-Agent headers;
- **routes:** every entry of `spec/names.json` calls the right method and path (read the table and the
  spec from `../../spec/`, or a copy generated into the test folder, so a new operation fails the test
  until its method exists), including a path parameter that needs URL-encoding and query encoding;
- decoding of a realistic success response for a few calls (with an extra unknown field);
- the three error forms -> `RoamifyError` fields; a network error;
- named errors: each row of the table above (the 404 "API key not found" case included), an unlisted status
  such as `418` giving the base error, and every named error still being the base error;
- retries: 429 then 200 on POST; 503 then 200 on GET; 503 on POST not retried; `Retry-After`;
  `maxRetries` 0 means one attempt;
- webhook verification as above.

## Scope

The SDKs cover exactly the operations in `spec/openapi.source.json`, the spec published with the public
documentation. An operation is added to the SDKs only after it is added there.
