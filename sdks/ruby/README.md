# Roamify Ruby SDK

Ruby client for the Roamify partner API: eSIM catalog, orders, eSIMs, balance, vouchers, refunds, insurance,
exchange rates and affiliate packages.

> **Not yet published.** The `roamify` gem is not on RubyGems yet. Until it is, build it from this folder
> (`gem build roamify.gemspec`) or point Bundler at the repository.

- Ruby 3.0 or later, **no runtime dependencies**: requests go through `Net::HTTP` from the standard library.
- Answers are the generated models (`lib/roamify/models`), the whole `{status, data, ...}` envelope.

## Install

```ruby
# Gemfile
gem "roamify", "~> 0.1"
# until it is published:
gem "roamify", git: "https://github.com/RoamifyHQ/roamify-sdks", glob: "sdks/ruby/*.gemspec"
```

```ruby
require "roamify"
```

## Environments

| Environment | Option | Base URL |
|---|---|---|
| Production (default) | `environment: :production` | `https://api.getroamify.com` |
| Development | `environment: :development` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `base_url: "http://localhost:4010"` sends requests to
a proxy or a mock server instead, and wins over `environment`.

```ruby
client = Roamify::Client.new(
  api_key: "your-access-token", # default: ENV["ROAMIFY_API_KEY"]
  environment: :development,    # default: :production
  timeout: 30,                  # seconds per request; default 60
  max_retries: 2,               # default 0; see Retries
  transport: nil                # optional: any object with #call(Roamify::Request) -> Roamify::Response
)
```

Without `api_key:` the client reads `ROAMIFY_API_KEY` and raises `ArgumentError` with a clear message when it is not
set. The token is the Access Token (called API Key) from the Roamify Partner Portal; every request sends it as
`Authorization: Bearer <token>` and identifies itself as `User-Agent: roamify-ruby/0.1.0`.

## Quick start

```ruby
client = Roamify::Client.new # reads ROAMIFY_API_KEY

# 1. Packages for Japan.
packages = client.esims.list_packages(country_code: "JP")
destination = packages.data.packages.first
package = destination.packages.first
puts destination.country_name, package.package_id, package.price

# 2. An order with your own referenceId.
order = client.orders.create(
  items: [{ packageId: package.package_id, quantity: 1 }],
  referenceId: "my-order-1001"
)
puts order.data.id, order.data.status

# 3. Usage of an eSIM.
usage = client.esims.get_usage(iccid: "8988000000000000001")
puts "#{usage.data.remaining_data} of #{usage.data.allowed_data}"
```

How calls are shaped:

- A path parameter is the first positional argument (`client.vouchers.get("voucher-id")`); it is URL-encoded.
- Query parameters are keyword arguments in snake_case (`country_code:`), mapped to the API's names
  (`countryCode`); the API's own names are accepted too. `nil` values are not sent; an unknown keyword or a missing
  required one raises `ArgumentError`.
- A request body is a Hash with the API's field names (`referenceId`, `packageId`), passed as keyword arguments as
  above or as one Hash argument, or the generated model:
  `client.orders.create(Roamify::CreateEsimOrderRequest.new(items: [...], reference_id: "my-order-1001"))`.
- Per-call options: `request_options: { timeout: 120 }`.
- Model attributes are snake_case (`package_id`, `reference_id`); `to_hash` gives the API's JSON back.
- `client.esims.provision` and `client.esims.list` return `data` as plain JSON (a Hash or an Array), depending on the
  request.
- Unknown fields in an answer never fail decoding (the models skip them).

## Resources and methods

| Resource | Method | HTTP |
|---|---|---|
| `health` | `check` | `GET /api/health` |
| `esims` | `list_countries(geography:)` | `GET /api/esim/countries` |
| `esims` | `list_packages(page:, page_size:, country:, country_code:, code:, geography:, days:, gbs:, is_unlimited:, package_id:)` | `GET /api/esim/packages` |
| `esims` | `list_devices` | `GET /api/compatible-devices` |
| `esims` | `provision(body)` | `POST /api/esim/apply` |
| `esims` | `get(iccid:, esim_id:)` | `GET /api/esim` |
| `esims` | `list(status:, limit:, reference_id:)` | `GET /api/esims` |
| `esims` | `get_usage(iccid:)` | `GET /api/esim/usage` |
| `esims` | `get_usage_records(iccid:)` | `GET /api/esim/usage/details` |
| `esims` | `list_top_ups(iccid:, days:, gbs:, is_unlimited:, package_id:)` | `GET /api/esim/topup/packages` |
| `esims` | `list_package_history(iccid:)` | `GET /api/esim/history` |
| `esims` | `send_sms(body)` | `POST /api/esim/sms` |
| `esims` | `create_install_guide(body)` | `POST /api/esim/link` |
| `esims` | `list_events(iccid:, esim_id:, reference_id:)` | `GET /api/esim/events` |
| `orders` | `create(body)` | `POST /api/esim/order` |
| `orders` | `create_instant(body)` | `POST /api/esim/order/instant` |
| `orders` | `top_up(body)` | `POST /api/esim/order/topup` |
| `orders` | `get(order_id:, reference_id:)` | `GET /api/esim/order` |
| `orders` | `list(status:, limit:)` | `GET /api/esim/orders` |
| `balance` | `get` | `GET /api/balance` |
| `vouchers` | `create(body)` | `POST /api/esim/vouchers` |
| `vouchers` | `list(reference_id:, status:, package_id:, limit:)` | `GET /api/esim/vouchers` |
| `vouchers` | `get(voucher_id)` | `GET /api/esim/voucher/{voucherId}` |
| `vouchers` | `get_by_code(code)` | `GET /api/esim/voucher/code/{code}` |
| `vouchers` | `revoke(voucher_id)` | `PUT /api/esim/voucher/{voucherId}/revoke` |
| `refunds` | `create(body)` | `POST /api/refund` |
| `refunds` | `create_many(body)` | `POST /api/refund/bulk` |
| `refunds` | `get(refund_id:, esim_id:, iccid:)` | `GET /api/refund` |
| `refunds` | `list(status:, iccid:, esim_id:, limit:, cursor:)` | `GET /api/refunds` |
| `refunds` | `cancel(refund_id)` | `PUT /api/refund/{refundId}/cancel` |
| `insurance` | `list_countries(geography:)` | `GET /api/insurance/countries` |
| `insurance` | `list_packages(geography:, country:, country_code:, package_id:, day:)` | `GET /api/insurance/packages` |
| `insurance` | `get_package(package_id:)` | `GET /api/insurance/package` |
| `insurance` | `create_order(body)` | `POST /api/insurance/order` |
| `insurance` | `get_order(order_id:, reference_id:)` | `GET /api/insurance/order` |
| `insurance` | `list_orders(status:, limit:)` | `GET /api/insurance/orders` |
| `insurance` | `issue_policy(body)` | `POST /api/insurance/apply` |
| `insurance` | `get_policy(policy_id:)` | `GET /api/insurance/policy` |
| `insurance` | `list_policies(order_id:, status:, limit:)` | `GET /api/insurance/policies` |
| `rates` | `list_currencies` | `GET /api/currencies` |
| `rates` | `get(source:, target:, datetime:, from:, to:, interval:)` | `GET /api/rates` |
| `affiliate` | `list_links(partner_slug, country_code:, country:, code:, geography:, days:, gbs:, is_unlimited:, package_id:)` | `GET /api/esim/{partnerSlug}/packages` |

All keyword arguments are optional except `iccid:` on `get_usage`, `get_usage_records`, `list_top_ups` and
`list_package_history`, `package_id:` on `insurance.get_package` and `policy_id:` on `insurance.get_policy`.
`health.check`, `esims.list_countries` and `insurance.list_countries` are public endpoints; the token is sent anyway
and ignored there.

## Errors

Every failed call raises `Roamify::Error` (a `StandardError`):

```ruby
begin
  client.refunds.create(productType: "esim", esimId: "...", reason: "OTHER", notes: "...")
rescue Roamify::Error => e
  e.status  # HTTP status; nil when no answer arrived (network error, timeout)
  e.message # body "message", else "error", else the HTTP reason
  e.code    # body "code" (refund endpoints, e.g. "REFUND_NOT_ELIGIBLE"), or nil
  e.body    # parsed JSON body (Hash), or the raw text
  e.headers # response headers (lower-case names)
  e.cause   # the original exception of a network error
end
```

The API answers errors in three forms, all read into the same fields: `{"message", "status": "failed"}` (most),
`{"message", "status", "code", ...}` (refunds, with `reasons` or `refundId`), and `{"error"}` (validation errors and
unexpected 500s). An unknown or rotated token answers `404` ("API key not found"). When an instant order's package
needs a travel date, the `400` body carries a `recovery` object (`e.body["recovery"]`): the order was created, so
apply it with a `startDate` rather than ordering again. Invalid arguments (a missing required keyword, an unknown
one, a missing API key) raise `ArgumentError` before any request is sent.

### Named errors

The error raised is a subclass of `Roamify::Error` chosen by status, so you can rescue one case without reading
`status`. Each one is still a `Roamify::Error` with every attribute above.

```ruby
begin
  client.vouchers.get("voucher-id")
rescue Roamify::NotFoundError
  # no such voucher
rescue Roamify::RateLimitError
  # slow down, or pass max_retries:
rescue Roamify::APIConnectionError => e
  # no answer arrived; e.is_a?(Roamify::APITimeoutError) when it timed out
end
```

| Error | When |
|---|---|
| `Roamify::BadRequestError` | `400` |
| `Roamify::AuthenticationError` | `401`; also a `404` whose `code` is `API_KEY_NOT_FOUND` or whose message contains "api key not found" (any case) |
| `Roamify::PermissionDeniedError` | `403` |
| `Roamify::NotFoundError` | any other `404` |
| `Roamify::ConflictError` | `409` |
| `Roamify::UnprocessableEntityError` | `422` |
| `Roamify::RateLimitError` | `429` |
| `Roamify::InternalServerError` | `500` and above |
| `Roamify::APIConnectionError` | no answer arrived (network error); `status` is nil |
| `Roamify::APITimeoutError` | the request timed out; a subclass of `Roamify::APIConnectionError` |

Any other status raises `Roamify::Error` itself.

## Retries

Retries are off by default (`max_retries: 0`: one attempt). With `max_retries: n`, a failed attempt is sent again up
to `n` times:

- `429 Too Many Requests` is retried for every method: the API rejects it before the endpoint runs.
- Network errors and `500`, `502`, `503`, `504` are retried only for `GET`.
- A `POST` or `PUT` is **never** retried on a 5xx or a network error: the first attempt may have gone through, and
  sending it again could create a second order, voucher batch or insurance policy. Give orders a `referenceId`
  instead; when you do not know whether an order went through, look it up with
  `client.orders.get(reference_id: "...")` before ordering again. A reused `referenceId` answers `409`.

The wait is exponential backoff from 500 ms (x2 per retry, full jitter), capped at 30 s. A `Retry-After` header
(seconds or an HTTP date) is honoured, capped at 30 s. The timeout applies to each attempt.

## Webhooks

Roamify signs each webhook with `X-Roamify-Signature`, the hex HMAC-SHA256 of the raw request body with your webhook
secret. Verify it on the raw body, before parsing:

```ruby
# Rails
raw = request.raw_post
signature = request.headers[Roamify::Webhooks::WEBHOOK_SIGNATURE_HEADER]
head :unauthorized and return unless Roamify::Webhooks.verify_signature(raw, signature, ENV["ROAMIFY_WEBHOOK_SECRET"])
event = JSON.parse(raw)
```

The comparison is constant-time; a nil or empty signature or secret is rejected. The payload models (for example
`Roamify::EsimStatusEvent.build_from_hash(event)`) are generated too.

## Why Net::HTTP and not the generator's client

The `ruby` generator of openapi-generator writes a Faraday (or Typhoeus) based `ApiClient` and API classes. This
gem generates only the models and their base class; the transport, resources, errors, retries and webhooks are
hand-written on `Net::HTTP`. That keeps the gem free of runtime dependencies (no Faraday version conflicts in your
app) and lets the client follow the SDK contract exactly (error fields, retry rules, per-call timeouts). To use your
own HTTP stack, pass `transport:`.

## Development

`lib/roamify/models/*.rb`, `lib/roamify/api_model_base.rb` and `lib/roamify/version.rb` are generated from
`spec/openapi.json` by `generate.sh` (openapi-generator 7.17.0); do not edit them. Everything else is hand-written
and listed in `.openapi-generator-ignore`.

```sh
../../scripts/generate.sh ruby   # regenerate
bundle install && bundle exec rake test   # no network: a fake transport and a local socket server
gem build roamify.gemspec
```

The routes test reads `spec/names.json` and `spec/openapi.json`, so an operation added there fails until its method
exists in `lib/roamify/resources.rb`.
