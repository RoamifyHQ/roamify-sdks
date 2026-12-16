import pytest
import urllib3

from roamify import (
    APIConnectionError,
    APITimeoutError,
    AuthenticationError,
    BadRequestError,
    ConflictError,
    InternalServerError,
    NotFoundError,
    PermissionDeniedError,
    RateLimitError,
    RoamifyError,
    UnprocessableEntityError,
)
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
    assert type(err) is ConflictError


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
    assert type(err) is APIConnectionError


def test_timeout_is_api_timeout_error():
    boom = urllib3.exceptions.ReadTimeoutError(None, "/api/balance", "Read timed out.")
    http = FakeHttp(boom)
    with pytest.raises(APITimeoutError) as info:
        make_client(http).balance.get()
    err = info.value
    assert isinstance(err, APIConnectionError)
    assert isinstance(err, RoamifyError)
    assert err.status is None
    assert err.__cause__ is boom
    assert "timed out" in err.message


def test_connect_timeout_is_api_timeout_error():
    boom = urllib3.exceptions.ConnectTimeoutError(None, "Connection to host timed out")
    with pytest.raises(APITimeoutError):
        make_client(FakeHttp(boom)).balance.get()


NAMED = [
    ("400", 400, {"error": '"packageId" is required'}, BadRequestError),
    ("401", 401, {"message": "Unauthorized", "status": "failed"}, AuthenticationError),
    (
        "404 code API_KEY_NOT_FOUND",
        404,
        {"message": "Unknown token", "status": "failed", "code": "API_KEY_NOT_FOUND"},
        AuthenticationError,
    ),
    ("404 API key not found", 404, {"message": "API key not found", "status": "failed"}, AuthenticationError),
    ("404 api key not found any case", 404, {"error": "Error: api KEY Not Found."}, AuthenticationError),
    ("403", 403, {"message": "Forbidden", "status": "failed"}, PermissionDeniedError),
    ("other 404", 404, {"message": "eSIM not found", "status": "failed"}, NotFoundError),
    ("409", 409, {"message": "Insufficient balance", "status": "failed"}, ConflictError),
    ("422", 422, {"message": "Not eligible", "code": "REFUND_NOT_ELIGIBLE"}, UnprocessableEntityError),
    ("429", 429, {"message": "Too many requests", "status": "failed"}, RateLimitError),
    ("500", 500, {"error": "Internal error"}, InternalServerError),
    ("503", 503, {"message": "Unavailable"}, InternalServerError),
]


@pytest.mark.parametrize("status,body,expected", [row[1:] for row in NAMED], ids=[row[0] for row in NAMED])
def test_named_errors(status, body, expected):
    http = FakeHttp(reply(status, body, headers={"X-Request-Id": "req_n"}))
    with pytest.raises(RoamifyError) as info:
        make_client(http).balance.get()
    err = info.value
    assert type(err) is expected
    assert isinstance(err, RoamifyError)
    assert err.status == status
    assert err.message == body.get("message", body.get("error"))
    assert err.code == body.get("code")
    assert err.body == body
    assert err.headers["x-request-id"] == "req_n"
    assert repr(err).startswith(expected.__name__ + "(")


def test_unlisted_status_gives_the_base_error():
    http = FakeHttp(reply(418, {"message": "I'm a teapot"}))
    with pytest.raises(RoamifyError) as info:
        make_client(http).balance.get()
    assert type(info.value) is RoamifyError
    assert (info.value.status, info.value.message) == (418, "I'm a teapot")


ALL_NAMED = [
    BadRequestError,
    AuthenticationError,
    PermissionDeniedError,
    NotFoundError,
    ConflictError,
    UnprocessableEntityError,
    RateLimitError,
    InternalServerError,
    APIConnectionError,
    APITimeoutError,
]


@pytest.mark.parametrize("cls", ALL_NAMED, ids=[c.__name__ for c in ALL_NAMED])
def test_every_named_error_is_the_base_error(cls):
    assert issubclass(cls, RoamifyError)
    root = ValueError("root")
    try:
        try:
            raise root
        except ValueError as e:
            raise cls("m", status=400, code="C", body={"a": 1}, headers={"h": "v"}) from e
    except RoamifyError as caught:
        err = caught
    assert isinstance(err, cls) and isinstance(err, RoamifyError)
    assert (err.message, err.status, err.code, err.body, err.headers) == ("m", 400, "C", {"a": 1}, {"h": "v"})
    assert err.cause is root and err.__cause__ is root
    assert str(err) == "400 C: m"


def test_api_timeout_error_is_an_api_connection_error():
    assert issubclass(APITimeoutError, APIConnectionError)


def test_from_response_on_the_base_picks_the_named_error():
    err = RoamifyError.from_response(404, "Not Found", b'{"message": "Voucher not found"}', {})
    assert type(err) is NotFoundError
