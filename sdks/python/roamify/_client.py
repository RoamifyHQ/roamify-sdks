"""Hand-written client for the Roamify partner API. The generated code lives in ``roamify._generated``."""

from __future__ import annotations

import os
from typing import Any, Dict, Optional, Type, TypeVar, Union

import urllib3

from ._errors import error_class_for
from ._generated.api import (
    AffiliateApi,
    BalanceApi,
    ESIMCatalogApi,
    ESIMsApi,
    ExchangeRatesApi,
    HealthApi,
    InsuranceApi,
    OrdersApi,
    RefundsApi,
    VouchersApi,
)
from ._generated.api_client import ApiClient
from ._generated.configuration import Configuration
from ._generated.exceptions import ApiException
from ._generated.models import (
    AffiliatePackagesResponse,
    ApplyEsimProfileRequest,
    ApplyEsimProfileResponse,
    ApplyInsuranceRequest,
    BalanceResponse,
    BulkRefundResponse,
    CompatibleDevicesResponse,
    CreateBulkRefundRequest,
    CreateEsimLinkRequest,
    CreateEsimOrderRequest,
    CreateInsuranceOrderRequest,
    CreateRefundRequest,
    CreateRefundResponse,
    CreateTopUpOrderRequest,
    CreateVouchersRequest,
    CreateVouchersResponse,
    CurrenciesResponse,
    EsimCountriesResponse,
    EsimEvents,
    EsimLinkResponse,
    EsimOrderResponse,
    EsimOrdersResponse,
    EsimPackagesHistoryResponse,
    EsimPackagesResponse,
    EsimResponse,
    EsimsResponse,
    EsimUsageDetailsResponse,
    EsimUsageResponse,
    ExchangeRatesResponse,
    HealthResponse,
    InstantEsimOrderResponse,
    InsuranceCountriesResponse,
    InsuranceOrderResponse,
    InsuranceOrdersResponse,
    InsurancePackageResponse,
    InsurancePackagesResponse,
    InsurancePoliciesResponse,
    InsurancePolicyResponse,
    RefundRequestResponse,
    RefundRequestsResponse,
    RevokeVoucherResponse,
    SendEsimSmsRequest,
    SendEsimSmsResponse,
    TopUpPackagesResponse,
    VoucherResponse,
    VouchersResponse,
)
from ._transport import Transport
from ._version import __version__

__all__ = ["Roamify", "ENVIRONMENTS", "PRODUCTION", "DEVELOPMENT"]

PRODUCTION = "production"
DEVELOPMENT = "development"

#: The two Roamify environments. An access token works only in the environment that issued it.
ENVIRONMENTS: Dict[str, str] = {
    PRODUCTION: "https://api.getroamify.com",
    DEVELOPMENT: "https://api-dev.getroamify.com",
}

DEFAULT_TIMEOUT = 60.0

_Api = TypeVar("_Api")


class Roamify:
    """Client for the Roamify partner API.

    Args:
        api_key: Partner Portal access token. Default: the ``ROAMIFY_API_KEY`` environment variable.
        environment: ``"production"`` (default) or ``"development"``.
        base_url: overrides the environment's URL (for a proxy or a mock server).
        max_retries: retries on top of the first attempt. Default 0 (no retries).
        timeout: per-request timeout in seconds. Default 60.
        http_client: a ``urllib3.PoolManager`` (or ``ProxyManager``) to send requests with.
    """

    health: "HealthResource"
    esims: "EsimsResource"
    orders: "OrdersResource"
    balance: "BalanceResource"
    vouchers: "VouchersResource"
    refunds: "RefundsResource"
    insurance: "InsuranceResource"
    rates: "RatesResource"
    affiliate: "AffiliateResource"

    def __init__(
        self,
        api_key: Optional[str] = None,
        *,
        environment: str = PRODUCTION,
        base_url: Optional[str] = None,
        max_retries: int = 0,
        timeout: float = DEFAULT_TIMEOUT,
        http_client: Any = None,
    ) -> None:
        key = api_key if api_key is not None else os.environ.get("ROAMIFY_API_KEY")
        if not key:
            raise ValueError(
                "Roamify: no API key. Pass api_key=... or set the ROAMIFY_API_KEY environment variable "
                "(the access token from the Partner Portal)."
            )
        if environment not in ENVIRONMENTS:
            raise ValueError(f"Roamify: unknown environment {environment!r}. Use 'production' or 'development'.")
        if not isinstance(max_retries, int) or isinstance(max_retries, bool) or max_retries < 0:
            raise ValueError("Roamify: max_retries must be a whole number, 0 or more.")
        self.base_url = (base_url if base_url is not None else ENVIRONMENTS[environment]).rstrip("/")
        self.environment = environment
        self.max_retries = max_retries
        self.timeout = timeout
        self._owns_http_client = http_client is None
        self._http_client = http_client if http_client is not None else urllib3.PoolManager()
        self._transport = Transport(self._http_client, max_retries=max_retries, timeout=timeout)

        configuration = Configuration(host=self.base_url)
        self._api_client = ApiClient(configuration)
        self._api_client.rest_client = self._transport  # type: ignore[assignment]
        self._api_client.user_agent = f"roamify-python/{__version__}"
        self._api_client.set_default_header("Authorization", f"Bearer {key}")
        self._apis: Dict[type, Any] = {}

        self.health = HealthResource(self)
        self.esims = EsimsResource(self)
        self.orders = OrdersResource(self)
        self.balance = BalanceResource(self)
        self.vouchers = VouchersResource(self)
        self.refunds = RefundsResource(self)
        self.insurance = InsuranceResource(self)
        self.rates = RatesResource(self)
        self.affiliate = AffiliateResource(self)

    def __repr__(self) -> str:
        return f"Roamify(base_url={self.base_url!r})"

    def close(self) -> None:
        """Releases the connection pool (when the client created it)."""
        if self._owns_http_client:
            self._http_client.clear()

    def __enter__(self) -> "Roamify":
        return self

    def __exit__(self, *exc: Any) -> None:
        self.close()

    def _api(self, api_cls: Type[_Api]) -> _Api:
        api = self._apis.get(api_cls)
        if api is None:
            api = self._apis[api_cls] = api_cls(self._api_client)
        return api

    def _call(self, api_cls: type, method: str, timeout: Optional[float], **params: Any) -> Any:
        api = self._api(api_cls)
        # The generated methods validate their arguments with pydantic (which would turn a body dict into a
        # model and drop keys it does not know). Call the undecorated function so a dict body is sent as
        # given and the API stays the judge of what it accepts.
        fn = getattr(api_cls, method).raw_function
        try:
            return fn(api, **params, _request_timeout=timeout if timeout is not None else self.timeout)
        except ApiException as err:  # only for answers the generated client cannot read
            status = err.status or None
            message = err.reason or "Unreadable answer"
            error_cls = error_class_for(status, None, message)
            raise error_cls(message, status=status, body=err.body) from err


class _EnumValue(str):
    """A plain string where the generated code reads an enum's ``.value`` (accepts values newer than the SDK)."""

    @property
    def value(self) -> str:
        return str(self)


def _enum_value(value: Any) -> Any:
    if value is None or hasattr(value, "value"):
        return value
    return _EnumValue(value)


class _Resource:
    def __init__(self, client: Roamify) -> None:
        self._client = client

    def _call(self, api_cls: type, method: str, timeout: Optional[float], **params: Any) -> Any:
        return self._client._call(api_cls, method, timeout, **params)


class HealthResource(_Resource):
    """``client.health``"""

    def check(self, *, timeout: Optional[float] = None) -> HealthResponse:
        """Check API health. ``GET /api/health`` (getHealth)."""
        return self._call(HealthApi, "get_health", timeout)


class EsimsResource(_Resource):
    """``client.esims``"""

    def list_countries(
        self, *, geography: Optional[str] = None, timeout: Optional[float] = None
    ) -> EsimCountriesResponse:
        """Get eSIM supported countries. ``GET /api/esim/countries`` (getEsimCountries)."""
        return self._call(ESIMCatalogApi, "get_esim_countries", timeout, geography=geography)

    def list_packages(
        self,
        *,
        page: Optional[int] = None,
        page_size: Optional[int] = None,
        country: Optional[str] = None,
        country_code: Optional[str] = None,
        code: Optional[str] = None,
        geography: Optional[str] = None,
        days: Optional[int] = None,
        gbs: Optional[float] = None,
        is_unlimited: Optional[bool] = None,
        package_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> EsimPackagesResponse:
        """Get eSIM packages. ``GET /api/esim/packages`` (getEsimPackages)."""
        return self._call(
            ESIMCatalogApi,
            "get_esim_packages",
            timeout,
            page=page,
            page_size=page_size,
            country=country,
            country_code=country_code,
            code=code,
            geography=geography,
            days=days,
            gbs=gbs,
            is_unlimited=is_unlimited,
            package_id=package_id,
        )

    def list_devices(self, *, timeout: Optional[float] = None) -> CompatibleDevicesResponse:
        """List devices that support eSIM. ``GET /api/compatible-devices`` (getCompatibleDevices)."""
        return self._call(ESIMCatalogApi, "get_compatible_devices", timeout)

    def provision(
        self, body: Union[ApplyEsimProfileRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> ApplyEsimProfileResponse:
        """Provision an eSIM profile. ``POST /api/esim/apply`` (applyEsimProfile)."""
        return self._call(ESIMsApi, "apply_esim_profile", timeout, apply_esim_profile_request=body)

    def get(
        self, *, iccid: Optional[str] = None, esim_id: Optional[str] = None, timeout: Optional[float] = None
    ) -> EsimResponse:
        """Get eSIM by ICCID or eSIM ID. ``GET /api/esim`` (getEsim)."""
        return self._call(ESIMsApi, "get_esim", timeout, iccid=iccid, esim_id=esim_id)

    def list(
        self,
        *,
        status: Optional[str] = None,
        limit: Optional[int] = None,
        reference_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> EsimsResponse:
        """Get eSIMs list. ``GET /api/esims`` (listEsims)."""
        return self._call(ESIMsApi, "list_esims", timeout, status=status, limit=limit, reference_id=reference_id)

    def get_usage(self, *, iccid: str, timeout: Optional[float] = None) -> EsimUsageResponse:
        """Get eSIM usage. ``GET /api/esim/usage`` (getEsimUsage)."""
        return self._call(ESIMsApi, "get_esim_usage", timeout, iccid=iccid)

    def get_usage_records(self, *, iccid: str, timeout: Optional[float] = None) -> EsimUsageDetailsResponse:
        """Get an eSIM's detailed usage records. ``GET /api/esim/usage/details`` (getEsimUsageDetails)."""
        return self._call(ESIMsApi, "get_esim_usage_details", timeout, iccid=iccid)

    def list_top_ups(
        self,
        *,
        iccid: str,
        days: Optional[int] = None,
        gbs: Optional[float] = None,
        is_unlimited: Optional[bool] = None,
        package_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> TopUpPackagesResponse:
        """List top-up packages for an eSIM. ``GET /api/esim/topup/packages`` (getCompatibleTopUpPackages)."""
        return self._call(
            ESIMsApi,
            "get_compatible_top_up_packages",
            timeout,
            iccid=iccid,
            days=days,
            gbs=gbs,
            is_unlimited=is_unlimited,
            package_id=package_id,
        )

    def list_package_history(self, *, iccid: str, timeout: Optional[float] = None) -> EsimPackagesHistoryResponse:
        """List an eSIM's package history. ``GET /api/esim/history`` (getEsimPackagesHistory)."""
        return self._call(ESIMsApi, "get_esim_packages_history", timeout, iccid=iccid)

    def send_sms(
        self, body: Union[SendEsimSmsRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> SendEsimSmsResponse:
        """Send SMS. ``POST /api/esim/sms`` (sendEsimSms)."""
        return self._call(ESIMsApi, "send_esim_sms", timeout, send_esim_sms_request=body)

    def create_install_guide(
        self, body: Union[CreateEsimLinkRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> EsimLinkResponse:
        """Create a hosted installation guide link. ``POST /api/esim/link`` (createEsimLink)."""
        return self._call(ESIMsApi, "create_esim_link", timeout, create_esim_link_request=body)

    def list_events(
        self,
        *,
        iccid: Optional[str] = None,
        esim_id: Optional[str] = None,
        reference_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> EsimEvents:
        """Get eSIM events. ``GET /api/esim/events`` (getEsimEvents)."""
        return self._call(ESIMsApi, "get_esim_events", timeout, iccid=iccid, esim_id=esim_id, reference_id=reference_id)


class OrdersResource(_Resource):
    """``client.orders``"""

    def create(
        self, body: Union[CreateEsimOrderRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> EsimOrderResponse:
        """Create eSIM order. ``POST /api/esim/order`` (createEsimOrder)."""
        return self._call(OrdersApi, "create_esim_order", timeout, create_esim_order_request=body)

    def create_instant(
        self, body: Union[CreateEsimOrderRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> InstantEsimOrderResponse:
        """Create instant eSIM order. ``POST /api/esim/order/instant`` (createInstantEsimOrder)."""
        return self._call(OrdersApi, "create_instant_esim_order", timeout, create_esim_order_request=body)

    def top_up(
        self, body: Union[CreateTopUpOrderRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> EsimOrderResponse:
        """Top up an existing eSIM. ``POST /api/esim/order/topup`` (createTopUpOrder)."""
        return self._call(OrdersApi, "create_top_up_order", timeout, create_top_up_order_request=body)

    def get(
        self,
        *,
        order_id: Optional[str] = None,
        reference_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> EsimOrderResponse:
        """Get eSIM order. ``GET /api/esim/order`` (getEsimOrder)."""
        return self._call(OrdersApi, "get_esim_order", timeout, order_id=order_id, reference_id=reference_id)

    def list(
        self, *, status: Optional[str] = None, limit: Optional[int] = None, timeout: Optional[float] = None
    ) -> EsimOrdersResponse:
        """Get eSIM orders. ``GET /api/esim/orders`` (listEsimOrders)."""
        return self._call(OrdersApi, "list_esim_orders", timeout, status=status, limit=limit)


class BalanceResource(_Resource):
    """``client.balance``"""

    def get(self, *, timeout: Optional[float] = None) -> BalanceResponse:
        """Get account balance. ``GET /api/balance`` (getBalance)."""
        return self._call(BalanceApi, "get_balance", timeout)


class VouchersResource(_Resource):
    """``client.vouchers``"""

    def create(
        self, body: Union[CreateVouchersRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> CreateVouchersResponse:
        """Create vouchers. ``POST /api/esim/vouchers`` (createVouchers)."""
        return self._call(VouchersApi, "create_vouchers", timeout, create_vouchers_request=body)

    def list(
        self,
        *,
        reference_id: Optional[str] = None,
        status: Optional[str] = None,
        package_id: Optional[str] = None,
        limit: Optional[int] = None,
        timeout: Optional[float] = None,
    ) -> VouchersResponse:
        """Get vouchers. ``GET /api/esim/vouchers`` (listVouchers)."""
        return self._call(
            VouchersApi,
            "list_vouchers",
            timeout,
            reference_id=reference_id,
            status=status,
            package_id=package_id,
            limit=limit,
        )

    def get(self, voucher_id: str, *, timeout: Optional[float] = None) -> VoucherResponse:
        """Get voucher. ``GET /api/esim/voucher/{voucherId}`` (getVoucher)."""
        return self._call(VouchersApi, "get_voucher", timeout, voucher_id=voucher_id)

    def get_by_code(self, code: str, *, timeout: Optional[float] = None) -> VoucherResponse:
        """Get voucher by code. ``GET /api/esim/voucher/code/{code}`` (getVoucherByCode)."""
        return self._call(VouchersApi, "get_voucher_by_code", timeout, code=code)

    def revoke(self, voucher_id: str, *, timeout: Optional[float] = None) -> RevokeVoucherResponse:
        """Revoke voucher. ``PUT /api/esim/voucher/{voucherId}/revoke`` (revokeVoucher)."""
        return self._call(VouchersApi, "revoke_voucher", timeout, voucher_id=voucher_id)


class RefundsResource(_Resource):
    """``client.refunds``"""

    def create(
        self, body: Union[CreateRefundRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> CreateRefundResponse:
        """Create a refund request. ``POST /api/refund`` (createRefundRequest)."""
        return self._call(RefundsApi, "create_refund_request", timeout, create_refund_request=body)

    def create_many(
        self, body: Union[CreateBulkRefundRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> BulkRefundResponse:
        """Create many refund requests in one call. ``POST /api/refund/bulk`` (createBulkRefundRequests)."""
        return self._call(RefundsApi, "create_bulk_refund_requests", timeout, create_bulk_refund_request=body)

    def get(
        self,
        *,
        refund_id: Optional[str] = None,
        esim_id: Optional[str] = None,
        iccid: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> RefundRequestResponse:
        """Get a refund request. ``GET /api/refund`` (getRefundRequest)."""
        return self._call(RefundsApi, "get_refund_request", timeout, refund_id=refund_id, esim_id=esim_id, iccid=iccid)

    def list(
        self,
        *,
        status: Optional[str] = None,
        iccid: Optional[str] = None,
        esim_id: Optional[str] = None,
        limit: Optional[int] = None,
        cursor: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> RefundRequestsResponse:
        """List refund requests. ``GET /api/refunds`` (listRefundRequests)."""
        return self._call(
            RefundsApi,
            "list_refund_requests",
            timeout,
            status=_enum_value(status),
            iccid=iccid,
            esim_id=esim_id,
            limit=limit,
            cursor=cursor,
        )

    def cancel(self, refund_id: str, *, timeout: Optional[float] = None) -> RefundRequestResponse:
        """Cancel a refund request. ``PUT /api/refund/{refundId}/cancel`` (cancelRefundRequest)."""
        return self._call(RefundsApi, "cancel_refund_request", timeout, refund_id=refund_id)


class InsuranceResource(_Resource):
    """``client.insurance``"""

    def list_countries(
        self, *, geography: Optional[str] = None, timeout: Optional[float] = None
    ) -> InsuranceCountriesResponse:
        """Get insurance countries. ``GET /api/insurance/countries`` (getInsuranceCountries)."""
        return self._call(InsuranceApi, "get_insurance_countries", timeout, geography=geography)

    def list_packages(
        self,
        *,
        geography: Optional[str] = None,
        country: Optional[str] = None,
        country_code: Optional[str] = None,
        package_id: Optional[str] = None,
        day: Optional[int] = None,
        timeout: Optional[float] = None,
    ) -> InsurancePackagesResponse:
        """Get insurance packages. ``GET /api/insurance/packages`` (getInsurancePackages)."""
        return self._call(
            InsuranceApi,
            "get_insurance_packages",
            timeout,
            geography=geography,
            country=country,
            country_code=country_code,
            package_id=package_id,
            day=day,
        )

    def get_package(self, *, package_id: str, timeout: Optional[float] = None) -> InsurancePackageResponse:
        """Get a single insurance package. ``GET /api/insurance/package`` (getInsurancePackage)."""
        return self._call(InsuranceApi, "get_insurance_package", timeout, package_id=package_id)

    def create_order(
        self, body: Union[CreateInsuranceOrderRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> InsuranceOrderResponse:
        """Create insurance order. ``POST /api/insurance/order`` (createInsuranceOrder)."""
        return self._call(InsuranceApi, "create_insurance_order", timeout, create_insurance_order_request=body)

    def get_order(
        self,
        *,
        order_id: Optional[str] = None,
        reference_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> InsuranceOrderResponse:
        """Get insurance order. ``GET /api/insurance/order`` (getInsuranceOrder)."""
        return self._call(InsuranceApi, "get_insurance_order", timeout, order_id=order_id, reference_id=reference_id)

    def list_orders(
        self, *, status: Optional[str] = None, limit: Optional[int] = None, timeout: Optional[float] = None
    ) -> InsuranceOrdersResponse:
        """Get insurance orders. ``GET /api/insurance/orders`` (listInsuranceOrders)."""
        return self._call(InsuranceApi, "list_insurance_orders", timeout, status=status, limit=limit)

    def issue_policy(
        self, body: Union[ApplyInsuranceRequest, Dict[str, Any]], *, timeout: Optional[float] = None
    ) -> InsurancePolicyResponse:
        """Issue a reserved insurance policy to a named traveller. ``POST /api/insurance/apply`` (applyInsurance)."""
        return self._call(InsuranceApi, "apply_insurance", timeout, apply_insurance_request=body)

    def get_policy(self, *, policy_id: str, timeout: Optional[float] = None) -> InsurancePolicyResponse:
        """Get insurance policy. ``GET /api/insurance/policy`` (getInsurancePolicy)."""
        return self._call(InsuranceApi, "get_insurance_policy", timeout, policy_id=policy_id)

    def list_policies(
        self,
        *,
        order_id: Optional[str] = None,
        status: Optional[str] = None,
        limit: Optional[int] = None,
        timeout: Optional[float] = None,
    ) -> InsurancePoliciesResponse:
        """Get insurance policies. ``GET /api/insurance/policies`` (listInsurancePolicies)."""
        return self._call(
            InsuranceApi, "list_insurance_policies", timeout, order_id=order_id, status=status, limit=limit
        )


class RatesResource(_Resource):
    """``client.rates``"""

    def list_currencies(self, *, timeout: Optional[float] = None) -> CurrenciesResponse:
        """Get supported currencies. ``GET /api/currencies`` (getCurrencies)."""
        return self._call(ExchangeRatesApi, "get_currencies", timeout)

    def get(
        self,
        *,
        source: Optional[str] = None,
        target: Optional[str] = None,
        datetime: Optional[str] = None,
        from_: Optional[str] = None,
        to: Optional[str] = None,
        interval: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> ExchangeRatesResponse:
        """Get exchange rates. ``GET /api/rates`` (getExchangeRates)."""
        return self._call(
            ExchangeRatesApi,
            "get_exchange_rates",
            timeout,
            source=source,
            target=target,
            datetime=datetime,
            var_from=from_,
            to=to,
            interval=interval,
        )


class AffiliateResource(_Resource):
    """``client.affiliate``"""

    def list_links(
        self,
        partner_slug: str,
        *,
        country_code: Optional[str] = None,
        country: Optional[str] = None,
        code: Optional[str] = None,
        geography: Optional[str] = None,
        days: Optional[int] = None,
        gbs: Optional[float] = None,
        is_unlimited: Optional[bool] = None,
        package_id: Optional[str] = None,
        timeout: Optional[float] = None,
    ) -> AffiliatePackagesResponse:
        """List packages with your affiliate referral links.

        ``GET /api/esim/{partnerSlug}/packages`` (getAffiliatePackages).
        """
        return self._call(
            AffiliateApi,
            "get_affiliate_packages",
            timeout,
            partner_slug=partner_slug,
            country_code=country_code,
            country=country,
            code=code,
            geography=geography,
            days=days,
            gbs=gbs,
            is_unlimited=is_unlimited,
            package_id=package_id,
        )
