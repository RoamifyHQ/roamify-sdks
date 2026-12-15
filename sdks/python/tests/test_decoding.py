from roamify.models import EsimOrderResponse, EsimPackagesResponse
from tests.conftest import FIXTURES, FakeHttp, make_client, reply


def test_package_list_envelope_with_pagination_and_unknown_fields():
    http = FakeHttp(reply(200, FIXTURES["packages"]))
    res = make_client(http).esims.list_packages(country_code="JP", page_size=50)
    assert isinstance(res, EsimPackagesResponse)
    assert res.status == "success"
    assert res.pagination.total_items == 1
    dest = res.data.packages[0]
    assert dest.country_code == "JP"
    assert dest.packages[0].package_id == "esim-japan-7days-3gb-all"
    assert dest.packages[0].apn is None
    assert http.calls[0].url == "https://api.getroamify.com/api/esim/packages?pageSize=50&countryCode=JP"


def test_order():
    http = FakeHttp(reply(200, FIXTURES["order"]))
    res = make_client(http).orders.create(
        {"items": [{"packageId": "esim-japan-7days-3gb-all", "quantity": 1}], "referenceId": "my-order-1001"}
    )
    assert isinstance(res, EsimOrderResponse)
    assert res.data.id == "ord_7f3c1a"
    assert res.data.reference_id == "my-order-1001"
    assert res.data.items[0].esim_id == "esim_91ab"
    assert res.to_dict()["data"]["referenceId"] == "my-order-1001"


def test_usage_with_nulls_and_exchange_rates():
    http = FakeHttp(reply(200, FIXTURES["usage"]), reply(200, FIXTURES["rates"]))
    c = make_client(http)
    usage = c.esims.get_usage(iccid="8988000000000000001")
    assert usage.data.remaining_data == 2048.5
    assert usage.data.allowed_sms is None
    rates = c.exchange_rates.get(source="USD", target="EUR,JPY")
    assert [r.target for r in rates.data] == ["EUR", "JPY"]
    assert http.calls[1].url == "https://api.getroamify.com/api/rates?source=USD&target=EUR%2CJPY"


def test_esims_list_data_is_plain_json_in_both_shapes():
    http = FakeHttp(reply(200, FIXTURES["esimsArray"]), reply(200, FIXTURES["esimsByReference"]))
    c = make_client(http)
    assert isinstance(c.esims.list(limit=10).data, list)
    by_ref = c.esims.list(reference_id="my-order-1001")
    assert by_ref.data == {"esims": [{"id": "esim_91ab", "iccid": "8988000000000000001", "status": "active"}]}
