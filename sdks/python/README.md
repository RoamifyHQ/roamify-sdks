# Roamify SDK for Python

Official client for the Roamify partner API: eSIMs, orders, vouchers, refunds, travel insurance, exchange rates
and affiliate packages. Python 3.9+, typed (pydantic v2 models), built on urllib3.

> **Not yet published.** `roamify` 0.1.0 is not on PyPI yet. Until it is, install it from this repository:
> `pip install ./sdks/python`.

## Install

```bash
pip install roamify
```

## Environments

| Environment | Base URL |
|---|---|
| `"production"` (default) | `https://api.getroamify.com` |
| `"development"` | `https://api-dev.getroamify.com` |

An access token works only in the environment that issued it. `base_url` overrides both (for a proxy or a mock
server).

## Quick start

```python
from roamify import Roamify, RoamifyError

roamify = Roamify(environment="development")  # api_key defaults to ROAMIFY_API_KEY; production is the default

# 1. Packages for Japan
catalog = roamify.esims.list_packages(country_code="JP")
package = catalog.data.packages[0].packages[0]

# 2. Order one, with your own referenceId (store it before you send the order)
order = roamify.orders.create(
    {"items": [{"packageId": package.package_id, "quantity": 1}], "referenceId": "my-order-1001"}
)

# 3. Generate the eSIM profile, then read its usage
applied = roamify.esims.provision({"referenceId": "my-order-1001"})
esims = applied.data  # plain JSON: one eSIM for esimId, a list for referenceId
usage = roamify.esims.get_usage(iccid=esims[0]["iccid"])
print(order.data.id, usage.data.remaining_data, usage.data.allowed_data)
```

`orders.create_instant` orders and fulfils in one call (no `esims.provision`); give it a generous timeout.

Options:

```python
roamify = Roamify(
    "token",                       # default: ROAMIFY_API_KEY
    environment="production",      # or "development"
    base_url="http://localhost:4010",  # optional override, wins over environment
    max_retries=2,                 # default 0: no retries
    timeout=60,                    # per request, in seconds (default 60)
    http_client=urllib3.PoolManager(),  # optional: your own pool or ProxyManager
)
```

Every method takes `timeout=` (seconds) as its last keyword: `roamify.orders.create_instant(body, timeout=120)`.
`Roamify` is also a context manager (`with Roamify() as roamify: ...`) that releases its connection pool.

## Calls

A path parameter is the first argument. Query parameters are keyword arguments in snake_case and are sent with
the API's names (`page_size=50` is sent as `pageSize=50`; `from_=` is sent as `from`). A request body is a dict
with the API's own field names, sent as given, or a generated model (`from roamify.models import
CreateEsimOrderRequest`). Every call returns the API's whole answer as a model, `status`, `data` and, where the API
sends it, `pagination`; unknown fields in answers are ignored. `esims.provision` and `esims.list` return `data` as plain
JSON because its shape depends on what you send.

| Resource | Method | HTTP |
|---|---|---|
| `health` | `check()` | `GET /api/health` |
| `esims` | `list_countries(geography=)` | `GET /api/esim/countries` |
| | `list_packages(country_code=, page=, page_size=, ...)` | `GET /api/esim/packages` |
| | `list_devices()` | `GET /api/compatible-devices` |
| | `provision({"esimId" \| "referenceId", "startDate"})` | `POST /api/esim/apply` |
| | `get(iccid= \| esim_id=)` | `GET /api/esim` |
| | `list(status=, limit=, reference_id=)` | `GET /api/esims` |
| | `get_usage(iccid=)` | `GET /api/esim/usage` |
| | `get_usage_records(iccid=)` | `GET /api/esim/usage/details` |
| | `list_top_ups(iccid=, ...)` | `GET /api/esim/topup/packages` |
| | `list_package_history(iccid=)` | `GET /api/esim/history` |
| | `send_sms(body)` | `POST /api/esim/sms` |
| | `create_install_guide({"iccid" \| "esimId"})` | `POST /api/esim/link` |
| | `list_events(iccid= \| esim_id= \| reference_id=)` | `GET /api/esim/events` |
| `orders` | `create({"items", "referenceId"})` | `POST /api/esim/order` |
| | `create_instant({"items", "referenceId"})` | `POST /api/esim/order/instant` |
| | `top_up({"iccid", "packageId", "referenceId"})` | `POST /api/esim/order/topup` |
| | `get(order_id= \| reference_id=)` | `GET /api/esim/order` |
| | `list(status=, limit=)` | `GET /api/esim/orders` |
| `balance` | `get()` | `GET /api/balance` |
| `vouchers` | `create({"packageId", "quantity", ...})` | `POST /api/esim/vouchers` |
| | `list(reference_id=, status=, package_id=, limit=)` | `GET /api/esim/vouchers` |
| | `get(voucher_id)` | `GET /api/esim/voucher/{voucherId}` |
| | `get_by_code(code)` | `GET /api/esim/voucher/code/{code}` |
| | `revoke(voucher_id)` | `PUT /api/esim/voucher/{voucherId}/revoke` |
| `refunds` | `create(body)` | `POST /api/refund` |
| | `create_many(body)` | `POST /api/refund/bulk` |
| | `get(refund_id= \| esim_id= \| iccid=)` | `GET /api/refund` |
| | `list(status=, iccid=, esim_id=, limit=, cursor=)` | `GET /api/refunds` |
| | `cancel(refund_id)` | `PUT /api/refund/{refundId}/cancel` |
| `insurance` | `list_countries(geography=)` | `GET /api/insurance/countries` |
| | `list_packages(country_code=, day=, ...)` | `GET /api/insurance/packages` |
| | `get_package(package_id=)` | `GET /api/insurance/package` |
| | `create_order(body)` | `POST /api/insurance/order` |
| | `get_order(order_id= \| reference_id=)` | `GET /api/insurance/order` |
| | `list_orders(status=, limit=)` | `GET /api/insurance/orders` |
| | `issue_policy(body)` | `POST /api/insurance/apply` |
| | `get_policy(policy_id=)` | `GET /api/insurance/policy` |
| | `list_policies(order_id=, status=, limit=)` | `GET /api/insurance/policies` |
| `rates` | `list_currencies()` | `GET /api/currencies` |
| | `get(source=, target=, datetime=, from_=, to=, interval=)` | `GET /api/rates` |
| `affiliate` | `list_links(partner_slug, country_code=, ...)` | `GET /api/esim/{partnerSlug}/packages` |

`a | b` means "send exactly one of them". The full parameter and field lists are in the
[API reference](https://docs.getroamify.com) and in the models (`roamify.models`).

## Errors

Every failure raises a `RoamifyError`:

| Attribute | Meaning |
|---|---|
| `status` | HTTP status; `None` for a network error or timeout (then `__cause__` is the original error) |
| `message` | the API's `message`, else its `error`, else the HTTP reason |
| `code` | the API's `code` when it sends one (refunds: `REFUND_NOT_ELIGIBLE`, ...), else `None` |
| `body` | the parsed JSON error body, or the raw text |
| `headers` | the response headers (lower-case names) |

```python
try:
    roamify.refunds.create({"productType": "esim", "esimId": esim_id, "reason": "TRIP_CANCELLED"})
except RoamifyError as error:
    if error.code == "REFUND_NOT_ELIGIBLE":
        ...  # tell the customer
    else:
        raise
```

The error raised is a named subclass of `RoamifyError` when one fits, so one case can be caught without reading
`status`. Each is still a `RoamifyError` with the attributes above:

| Class | When |
|---|---|
| `BadRequestError` | `400` |
| `AuthenticationError` | `401`, and the `404` of an unknown access token (`API key not found`) |
| `PermissionDeniedError` | `403` |
| `NotFoundError` | any other `404` |
| `ConflictError` | `409` |
| `UnprocessableEntityError` | `422` |
| `RateLimitError` | `429` |
| `InternalServerError` | `500` and above |
| `APIConnectionError` | no answer arrived (network error); `status` is `None` |
| `APITimeoutError` | the request timed out (also an `APIConnectionError`) |

Any other status raises the base `RoamifyError`.

```python
from roamify import NotFoundError, RateLimitError

try:
    roamify.vouchers.get(voucher_id)
except NotFoundError:
    ...  # no such voucher
except RateLimitError as error:
    ...  # slow down: error.headers.get("retry-after")
```

An unknown access token answers `404` (`API key not found`), raised as `AuthenticationError`. The instant order's
`400` carries a `recovery` object in `error.body` when the order was created but the eSIM needs a `startDate`: finish it with
`esims.provision`.

## Retries

Retries are off (`max_retries=0`). With `max_retries > 0` the SDK retries:

- `429` for every method: the API rejects it before the endpoint runs, so nothing happened;
- network errors, timeouts and `500`, `502`, `503`, `504` for `GET` only.

It never retries a `POST` or `PUT` after a `5xx` or a network error: the request may have reached the API, and a
second attempt could create a second order, voucher batch or insurance policy. Waits grow exponentially from
0.5 s (full jitter, at most 30 s) and follow `Retry-After` when the API sends it (also capped at 30 s).

To recover an order whose answer you did not get, send your own `referenceId` with every order and look it up
before ordering again: `roamify.orders.get(reference_id=...)`. The API refuses a second order with the same
`referenceId` (`409`), so repeating the same request cannot buy twice.

## Webhooks

Roamify signs each webhook with `X-Roamify-Signature`, the hex HMAC-SHA256 of the raw body with your webhook
secret. Verify it on the raw body, before parsing JSON:

```python
import os
from flask import Flask, abort, request
from roamify import WEBHOOK_SIGNATURE_HEADER, Webhooks

app = Flask(__name__)

@app.post("/webhooks/roamify")
def roamify_webhook():
    if not Webhooks.verify_signature(
        request.get_data(),  # raw bytes, exactly as received
        request.headers.get(WEBHOOK_SIGNATURE_HEADER),
        os.environ["ROAMIFY_WEBHOOK_SECRET"],
    ):
        abort(401)
    event = request.get_json()
    ...
    return "", 200
```

The comparison is constant-time; an empty or missing signature or secret returns `False`.

## Development

```bash
python -m venv .venv && . .venv/bin/activate
pip install -e ".[test]"
pytest            # no network
```

`roamify/_generated/` is generated by [openapi-generator](https://openapi-generator.tech) 7.17.0 (`python`,
pydantic v2 + urllib3) from `spec/openapi.json`; do not edit it. Regenerate with `scripts/generate.sh python` from
the repository root. The client (`roamify/_client.py`), errors, retries and webhooks are hand-written.
