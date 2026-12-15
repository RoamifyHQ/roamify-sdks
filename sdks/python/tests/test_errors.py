import pytest
import urllib3

from roamify import RoamifyError
from tests.conftest import FakeHttp, FakeResponse, make_client, reply

ORDER = {"items": [{"packageId": "p", "quantity": 1}]}


def test_message_status_failed_form():
    body = {"message": "Insufficient balance", "status": "failed"}
    http = FakeHttp(reply(409, body, headers={"X-Request-Id": "req_1"}, reason="Conflict"))
    with pytest.raises(RoamifyError) as info:
        make_client(http).orders.create(ORDER)
    err = info.value
    assert err.status == 409
    assert err.message == "Insufficient balance"
    assert err.code is None
    assert err.body == body
    assert err.headers["x-request-id"] == "req_1"
    assert str(err) == "409: Insufficient balance"


def test_refund_form_with_code():
    body = {
        "message": "This eSIM is not eligible for a refund",
        "status": "failed",
        "code": "REFUND_NOT_ELIGIBLE",
        "reasons": [{"code": "ESIM_ALREADY_USED", "message": "Data was used"}],
    }
    http = FakeHttp(reply(422, body))
    with pytest.raises(RoamifyError) as info:
        make_client(http).refunds.create({"esimId": "esim_1", "reason": "OTHER", "notes": "n"})
    err = info.value
    assert (err.status, err.code) == (422, "REFUND_NOT_ELIGIBLE")
    assert err.message == "This eSIM is not eligible for a refund"
    assert err.body["reasons"][0]["code"] == "ESIM_ALREADY_USED"


def test_validation_error_form():
    http = FakeHttp(reply(400, {"error": '"packageId" is required'}))
    with pytest.raises(RoamifyError) as info:
        make_client(http).orders.create({"items": []})
    assert info.value.status == 400
    assert info.value.message == '"packageId" is required'
    assert info.value.code is None


def test_unknown_access_token_is_404():
    http = FakeHttp(reply(404, {"message": "API key not found", "status": "failed"}))
    with pytest.raises(RoamifyError) as info:
        make_client(http).balance.get()
    assert (info.value.status, info.value.message) == (404, "API key not found")


def test_instant_order_400_keeps_recovery():
    body = {
        "message": "Package needs a start date",
        "status": "failed",
        "recovery": {"orderId": "ord_1", "referenceId": "r-1", "hint": "POST /api/esim/apply with startDate"},
    }
    http = FakeHttp(reply(400, body))
    with pytest.raises(RoamifyError) as info:
        make_client(http).orders.create_instant(ORDER)
    assert info.value.body["recovery"]["orderId"] == "ord_1"


def test_non_json_body_falls_back_to_reason():
    http = FakeHttp(FakeResponse(502, "<html>Bad gateway</html>", {"Content-Type": "text/html"}, "Bad Gateway"))
    with pytest.raises(RoamifyError) as info:
        make_client(http).balance.get()
    assert info.value.status == 502
    assert info.value.message == "Bad Gateway"
    assert info.value.body == "<html>Bad gateway</html>"


def test_network_error_keeps_the_cause():
    boom = urllib3.exceptions.NewConnectionError(None, "Connection refused")
    http = FakeHttp(boom)
    with pytest.raises(RoamifyError) as info:
        make_client(http).balance.get()
    err = info.value
    assert err.status is None and err.code is None
    assert err.__cause__ is boom and err.cause is boom
    assert "Connection refused" in err.message
