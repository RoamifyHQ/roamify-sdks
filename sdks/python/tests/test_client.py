import pytest

from roamify import ENVIRONMENTS, Roamify, __version__
from tests.conftest import FakeHttp, make_client, reply


def test_defaults_to_production():
    http = FakeHttp()
    c = make_client(http)
    assert c.base_url == "https://api.getroamify.com"
    c.balance.get()
    assert http.calls[0].url == "https://api.getroamify.com/api/balance"


def test_selects_production_and_development():
    assert ENVIRONMENTS == {
        "production": "https://api.getroamify.com",
        "development": "https://api-dev.getroamify.com",
    }
    http = FakeHttp()
    make_client(http, environment="production").balance.get()
    make_client(http, environment="development").balance.get()
    assert [c.url for c in http.calls] == [
        "https://api.getroamify.com/api/balance",
        "https://api-dev.getroamify.com/api/balance",
    ]


def test_base_url_wins_over_environment():
    http = FakeHttp()
    make_client(http, environment="development", base_url="http://localhost:4010/").balance.get()
    assert http.calls[0].url == "http://localhost:4010/api/balance"


def test_rejects_unknown_environment():
    with pytest.raises(ValueError, match="unknown environment"):
        make_client(FakeHttp(), environment="staging")


def test_reads_api_key_from_environment(monkeypatch):
    monkeypatch.setenv("ROAMIFY_API_KEY", "env_key")
    http = FakeHttp()
    Roamify(http_client=http).balance.get()
    assert http.calls[0].headers["authorization"] == "Bearer env_key"


def test_missing_api_key_fails_clearly(monkeypatch):
    monkeypatch.delenv("ROAMIFY_API_KEY", raising=False)
    with pytest.raises(ValueError, match="ROAMIFY_API_KEY"):
        Roamify(http_client=FakeHttp())


def test_rejects_negative_max_retries():
    with pytest.raises(ValueError, match="max_retries"):
        make_client(FakeHttp(), max_retries=-1)


def test_sends_bearer_auth_and_user_agent():
    http = FakeHttp()
    make_client(http).balance.get()
    assert http.calls[0].headers["authorization"] == "Bearer test_key"
    assert http.calls[0].headers["user-agent"] == f"roamify-python/{__version__}"
    assert __version__ == "0.1.0"


def test_sends_bearer_auth_on_public_endpoints():
    http = FakeHttp()
    c = make_client(http)
    c.health.get()
    c.esims.list_countries()
    c.insurance.list_countries()
    for call in http.calls:
        assert call.headers["authorization"] == "Bearer test_key"
        assert call.headers["user-agent"] == "roamify-python/0.1.0"


def test_sends_dict_body_as_given():
    http = FakeHttp()
    body = {"items": [{"packageId": "esim-jp-1gb", "quantity": 1}], "referenceId": "r-1", "futureField": 1}
    make_client(http).orders.create(body)
    call = http.calls[0]
    assert call.method == "POST"
    assert call.headers["content-type"] == "application/json"
    assert call.json() == body


def test_sends_model_body_by_api_names():
    from roamify.models import CreateEsimOrderRequest, OrderItemInput

    http = FakeHttp()
    body = CreateEsimOrderRequest(items=[OrderItemInput(package_id="esim-jp-1gb", quantity=2)], reference_id="r-2")
    make_client(http).orders.create(body)
    assert http.calls[0].json() == {"items": [{"packageId": "esim-jp-1gb", "quantity": 2}], "referenceId": "r-2"}


def test_snake_case_keywords_map_to_api_names():
    http = FakeHttp(reply(200, {"status": "success"}))
    c = make_client(http)
    c.esims.list_packages(country_code="JP", page_size=10, is_unlimited=False)
    c.exchange_rates.get(source="USD", from_="2026-01-01T00:00:00Z", to="2026-01-07T00:00:00Z", interval="day")
    assert http.calls[0].url.endswith("/api/esim/packages?pageSize=10&countryCode=JP&isUnlimited=false")
    assert "from=2026-01-01T00%3A00%3A00Z" in http.calls[1].url


def test_refund_status_filter_accepts_a_string_or_the_enum():
    from roamify.models import RefundStatus

    http = FakeHttp()
    c = make_client(http)
    c.refunds.list(status="PENDING")
    c.refunds.list(status=RefundStatus.REFUNDED)
    assert http.calls[0].url.endswith("/api/refunds?status=PENDING")
    assert http.calls[1].url.endswith("/api/refunds?status=REFUNDED")


def test_timeouts_default_and_per_call():
    http = FakeHttp()
    c = make_client(http, timeout=12)
    c.balance.get()
    c.balance.get(timeout=3)
    assert http.calls[0].timeout.total == 12
    assert http.calls[1].timeout.total == 3
    assert make_client(http).timeout == 60
