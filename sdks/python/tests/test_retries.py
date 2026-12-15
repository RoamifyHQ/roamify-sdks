import email.utils

import pytest
import urllib3

from roamify import RoamifyError
from roamify._transport import backoff_delay, parse_retry_after
from tests.conftest import FakeHttp, make_client, reply

ORDER = {"items": [{"packageId": "esim-japan-7days-3gb-all", "quantity": 1}], "referenceId": "r-1"}


def test_429_then_200_on_post(no_sleep):
    http = FakeHttp(reply(429, {"message": "Too many requests"}, {"Retry-After": "0"}), reply(200))
    res = make_client(http, max_retries=2).orders.create(ORDER)
    assert res.status == "success"
    assert [c.method for c in http.calls] == ["POST", "POST"]
    assert http.calls[0].body == http.calls[1].body


def test_503_then_200_on_get(no_sleep):
    http = FakeHttp(reply(503, {"message": "unavailable"}), reply(200))
    assert make_client(http, max_retries=2).balance.get().status == "success"
    assert len(http.calls) == 2
    assert len(no_sleep) == 1 and 0 <= no_sleep[0] < 0.5  # first backoff: [0, 500 ms)


def test_network_error_then_200_on_get(no_sleep):
    http = FakeHttp(urllib3.exceptions.ProtocolError("reset"), reply(200))
    assert make_client(http, max_retries=1).balance.get().status == "success"
    assert len(http.calls) == 2


def test_503_on_post_is_not_retried(no_sleep):
    http = FakeHttp(reply(503, {"message": "unavailable"}), reply(200))
    with pytest.raises(RoamifyError) as info:
        make_client(http, max_retries=3).orders.create(ORDER)
    assert info.value.status == 503
    assert len(http.calls) == 1


def test_network_error_on_put_is_not_retried(no_sleep):
    http = FakeHttp(urllib3.exceptions.ProtocolError("reset"), reply(200))
    with pytest.raises(RoamifyError) as info:
        make_client(http, max_retries=3).vouchers.revoke("v_1")
    assert info.value.status is None
    assert len(http.calls) == 1


def test_honours_retry_after(no_sleep):
    http = FakeHttp(reply(429, {"message": "slow down"}, {"Retry-After": "2"}), reply(200))
    make_client(http, max_retries=1).balance.get()
    assert no_sleep == [2.0]


def test_max_retries_zero_means_one_attempt(no_sleep):
    http = FakeHttp(reply(429, {"message": "slow down"}, {"Retry-After": "0"}), reply(200))
    with pytest.raises(RoamifyError) as info:
        make_client(http).balance.get()
    assert info.value.status == 429
    assert len(http.calls) == 1 and no_sleep == []


def test_stops_after_max_retries(no_sleep):
    http = FakeHttp(reply(503, {"message": "still down"}))
    with pytest.raises(RoamifyError) as info:
        make_client(http, max_retries=2).balance.get()
    assert (info.value.status, info.value.message) == (503, "still down")
    assert len(http.calls) == 3


def test_parse_retry_after():
    now = 1_765_756_800.0  # 2025-12-15T00:00:00Z
    assert parse_retry_after("2", now) == 2.0
    assert parse_retry_after("120", now) == 30.0
    assert parse_retry_after(email.utils.formatdate(now + 5, usegmt=True), now) == pytest.approx(5.0)
    assert parse_retry_after(email.utils.formatdate(now + 3600, usegmt=True), now) == 30.0
    assert parse_retry_after(email.utils.formatdate(now - 3600, usegmt=True), now) == 0.0
    assert parse_retry_after(None, now) is None
    assert parse_retry_after("soon", now) is None


def test_backoff_is_exponential_with_full_jitter_and_capped():
    assert backoff_delay(0, lambda: 0.999) == pytest.approx(0.4995)
    assert backoff_delay(1, lambda: 0.999) == pytest.approx(0.999)
    assert backoff_delay(3, lambda: 0.5) == pytest.approx(2.0)
    assert backoff_delay(20, lambda: 0.999) == pytest.approx(29.97)
    assert backoff_delay(5, lambda: 0.0) == 0.0
