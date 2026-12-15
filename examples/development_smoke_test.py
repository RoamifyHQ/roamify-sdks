"""Read-only smoke test of the Python SDK against the Roamify Development environment.

It only reads: no order, voucher, refund, SMS, link or policy is created.

    pip install -e sdks/python
    ROAMIFY_API_KEY=<your Development access token> python examples/development_smoke_test.py
"""
from roamify import Roamify, RoamifyError

roamify = Roamify(environment="development")

checks = [
    ("health.get", lambda: roamify.health.get()),
    ("esims.list_countries", lambda: roamify.esims.list_countries()),
    ("esims.list_packages JP", lambda: roamify.esims.list_packages(country_code="JP", page_size=5)),
    ("esims.list_compatible_devices", lambda: roamify.esims.list_compatible_devices()),
    ("esims.list", lambda: roamify.esims.list(limit=5)),
    ("orders.list", lambda: roamify.orders.list(limit=5)),
    ("balance.get", lambda: roamify.balance.get()),
    ("vouchers.list (403 unless vouchers are enabled)", lambda: roamify.vouchers.list(limit=5)),
    ("refunds.list", lambda: roamify.refunds.list(limit=5)),
    ("insurance.list_countries", lambda: roamify.insurance.list_countries()),
    ("insurance.list_orders", lambda: roamify.insurance.list_orders(limit=5)),
    ("exchange_rates.list_currencies", lambda: roamify.exchange_rates.list_currencies()),
    ("exchange_rates.get USD->EUR", lambda: roamify.exchange_rates.get(source="USD", target="EUR")),
]

failed = 0
for name, call in checks:
    try:
        answer = call()
        print(f"ok    {name}: status={getattr(answer, 'status', '?')}")
    except RoamifyError as error:
        failed += 1
        print(f"FAIL  {name}: HTTP {error.status} {error.message}")
    except Exception as error:  # a response the SDK could not decode
        failed += 1
        print(f"FAIL  {name}: {type(error).__name__}: {error}")

print(f"\n{len(checks) - failed}/{len(checks)} passed")
raise SystemExit(1 if failed else 0)
