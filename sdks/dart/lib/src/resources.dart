// Hand-written facade (listed in .openapi-generator-ignore). Methods follow spec/names.json.
import '../api.dart';
import 'http.dart';

/// API health check. Reached through [Roamify.health].
class HealthResource {
  /// Used by [Roamify]; not meant to be created directly.
  HealthResource(this._http);

  final RoamifyHttp _http;

  /// Check API health (`GET /api/health`, operation `getHealth`).
  Future<HealthResponse> check({Duration? timeout}) => _http.request(
        'GET',
        '/api/health',
        timeout: timeout,
        decode: HealthResponse.fromJson,
      );
}

/// eSIM catalog, profiles, usage, top-up packages, SMS, installation guide links and events. Reached through [Roamify.esims].
class EsimsResource {
  /// Used by [Roamify]; not meant to be created directly.
  EsimsResource(this._http);

  final RoamifyHttp _http;

  /// Get eSIM supported countries (`GET /api/esim/countries`, operation `getEsimCountries`).
  ///
  /// [geography]: Filter countries by geography scope. One of: local, regional, global.
  Future<EsimCountriesResponse> listCountries({String? geography, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/countries',
        query: {
          'geography': geography,
        },
        timeout: timeout,
        decode: EsimCountriesResponse.fromJson,
      );

  /// Get eSIM packages (`GET /api/esim/packages`, operation `getEsimPackages`).
  ///
  /// [page]: Page number to retrieve, starting at 1.
  /// [pageSize]: Destinations per page, from 1 to 250. Default 50.
  /// [country]: Full country name filter. Use the `name` value from `GET /api/esim/countries`.
  /// [countryCode]: ISO country code filter. Use the `code` value from `GET /api/esim/countries`.
  /// [code]: Only destinations whose network coverage (`signals[].code`) includes this country code, for example `FR`, so regional and global destinations that cover it are returned too. Accepted by the API; not in the guide.
  /// [geography]: The geography of the eSIM packages: `local`, `regional` or `global` packages. One of: local, regional, global.
  /// [days]: The number of days for which the eSIM package is valid.
  /// [gbs]: The amount of data in GB for which the eSIM package is valid.
  /// [isUnlimited]: The flag to indicate if the eSIM package is unlimited.
  /// [packageId]: The ID of the eSIM package.
  Future<EsimPackagesResponse> listPackages(
          {int? page,
          int? pageSize,
          String? country,
          String? countryCode,
          String? code,
          String? geography,
          int? days,
          num? gbs,
          bool? isUnlimited,
          String? packageId,
          Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/esim/packages',
        query: {
          'page': page,
          'pageSize': pageSize,
          'country': country,
          'countryCode': countryCode,
          'code': code,
          'geography': geography,
          'days': days,
          'gbs': gbs,
          'isUnlimited': isUnlimited,
          'packageId': packageId,
        },
        timeout: timeout,
        decode: EsimPackagesResponse.fromJson,
      );

  /// Get eSIM compatible devices (`GET /api/compatible-devices`, operation `getCompatibleDevices`).
  Future<CompatibleDevicesResponse> listDevices({Duration? timeout}) => _http.request(
        'GET',
        '/api/compatible-devices',
        timeout: timeout,
        decode: CompatibleDevicesResponse.fromJson,
      );

  /// Provision an eSIM profile (`POST /api/esim/apply`, operation `applyEsimProfile`).
  ///
  /// [body]: a [ApplyEsimProfileRequest] or a JSON map with its fields.
  Future<ApplyEsimProfileResponse> provision(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/apply',
        body: body,
        timeout: timeout,
        decode: ApplyEsimProfileResponse.fromJson,
      );

  /// Get eSIM by ICCID or eSIM ID (`GET /api/esim`, operation `getEsim`).
  ///
  /// [iccid]: The ICCID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`.
  /// [esimId]: The ID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`.
  Future<EsimResponse> get({String? iccid, String? esimId, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim',
        query: {
          'iccid': iccid,
          'esimId': esimId,
        },
        timeout: timeout,
        decode: EsimResponse.fromJson,
      );

  /// Get eSIMs list (`GET /api/esims`, operation `listEsims`).
  ///
  /// [status]: Filter by status: `NEW` (not yet processed), `READY` (ready to be downloaded), `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`. One of: NEW, READY, INSTALLED, REVOKED, EXPIRED, UNKNOWN.
  /// [limit]: The number of eSIMs to return.
  /// [referenceId]: Only the eSIMs of the order created with this `referenceId`. `status` and `limit` are then ignored, `data` becomes `{"esims": [...]}`, and an unknown `referenceId` answers `404`.
  Future<EsimsResponse> list({String? status, int? limit, String? referenceId, Duration? timeout}) => _http.request(
        'GET',
        '/api/esims',
        query: {
          'status': status,
          'limit': limit,
          'referenceId': referenceId,
        },
        timeout: timeout,
        decode: EsimsResponse.fromJson,
      );

  /// Get eSIM usage (`GET /api/esim/usage`, operation `getEsimUsage`).
  ///
  /// [iccid]: Required. The ICCID of the eSIM.
  Future<EsimUsageResponse> getUsage({required String iccid, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/usage',
        query: {
          'iccid': iccid,
        },
        timeout: timeout,
        decode: EsimUsageResponse.fromJson,
      );

  /// Get eSIM usage details (`GET /api/esim/usage/details`, operation `getEsimUsageDetails`).
  ///
  /// [iccid]: Required. The ICCID of the eSIM.
  Future<EsimUsageDetailsResponse> getUsageRecords({required String iccid, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/usage/details',
        query: {
          'iccid': iccid,
        },
        timeout: timeout,
        decode: EsimUsageDetailsResponse.fromJson,
      );

  /// Get eSIM compatible top-ups (`GET /api/esim/topup/packages`, operation `getCompatibleTopUpPackages`).
  ///
  /// [iccid]: Required. The ICCID of the eSIM.
  /// [days]: The number of days for which the eSIM package is valid.
  /// [gbs]: The amount of data in GB for which the eSIM package is valid.
  /// [isUnlimited]: The flag to indicate if the eSIM package is unlimited.
  /// [packageId]: The ID of the eSIM package.
  Future<TopUpPackagesResponse> listTopUps(
          {required String iccid, int? days, num? gbs, bool? isUnlimited, String? packageId, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/esim/topup/packages',
        query: {
          'iccid': iccid,
          'days': days,
          'gbs': gbs,
          'isUnlimited': isUnlimited,
          'packageId': packageId,
        },
        timeout: timeout,
        decode: TopUpPackagesResponse.fromJson,
      );

  /// Get eSIM packages history (`GET /api/esim/history`, operation `getEsimPackagesHistory`).
  ///
  /// [iccid]: Required. The ICCID of the eSIM.
  Future<EsimPackagesHistoryResponse> listPackageHistory({required String iccid, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/history',
        query: {
          'iccid': iccid,
        },
        timeout: timeout,
        decode: EsimPackagesHistoryResponse.fromJson,
      );

  /// Send SMS (`POST /api/esim/sms`, operation `sendEsimSms`).
  ///
  /// [body]: a [SendEsimSmsRequest] or a JSON map with its fields.
  Future<SendEsimSmsResponse> sendSms(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/sms',
        body: body,
        timeout: timeout,
        decode: SendEsimSmsResponse.fromJson,
      );

  /// Create a hosted installation guide link (`POST /api/esim/link`, operation `createEsimLink`).
  ///
  /// [body]: a [CreateEsimLinkRequest] or a JSON map with its fields.
  Future<EsimLinkResponse> createInstallGuide(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/link',
        body: body,
        timeout: timeout,
        decode: EsimLinkResponse.fromJson,
      );

  /// Get eSIM events (`GET /api/esim/events`, operation `getEsimEvents`).
  ///
  /// [iccid]: The ICCID of the eSIM. At least one of `iccid`, `esimId`, or `referenceId` is required. Send exactly one of `iccid`, `esimId` and `referenceId`.
  /// [esimId]: The esimId provided by Roamify. Send exactly one of `iccid`, `esimId` and `referenceId`.
  /// [referenceId]: The referenceId provided by you when creating the order. Send exactly one of `iccid`, `esimId` and `referenceId`.
  Future<EsimEvents> listEvents({String? iccid, String? esimId, String? referenceId, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/esim/events',
        query: {
          'iccid': iccid,
          'esimId': esimId,
          'referenceId': referenceId,
        },
        timeout: timeout,
        decode: EsimEvents.fromJson,
      );
}

/// eSIM orders and top-up orders. Reached through [Roamify.orders].
class OrdersResource {
  /// Used by [Roamify]; not meant to be created directly.
  OrdersResource(this._http);

  final RoamifyHttp _http;

  /// Create eSIM order (`POST /api/esim/order`, operation `createEsimOrder`).
  ///
  /// [body]: a [CreateEsimOrderRequest] or a JSON map with its fields.
  Future<EsimOrderResponse> create(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/order',
        body: body,
        timeout: timeout,
        decode: EsimOrderResponse.fromJson,
      );

  /// Create instant eSIM order (`POST /api/esim/order/instant`, operation `createInstantEsimOrder`).
  ///
  /// [body]: a [CreateEsimOrderRequest] or a JSON map with its fields.
  Future<InstantEsimOrderResponse> createInstant(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/order/instant',
        body: body,
        timeout: timeout,
        decode: InstantEsimOrderResponse.fromJson,
      );

  /// Create top-up order (`POST /api/esim/order/topup`, operation `createTopUpOrder`).
  ///
  /// [body]: a [CreateTopUpOrderRequest] or a JSON map with its fields.
  Future<EsimOrderResponse> topUp(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/order/topup',
        body: body,
        timeout: timeout,
        decode: EsimOrderResponse.fromJson,
      );

  /// Get eSIM order (`GET /api/esim/order`, operation `getEsimOrder`).
  ///
  /// [orderId]: The ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  /// [referenceId]: The reference ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  Future<EsimOrderResponse> get({String? orderId, String? referenceId, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/order',
        query: {
          'orderId': orderId,
          'referenceId': referenceId,
        },
        timeout: timeout,
        decode: EsimOrderResponse.fromJson,
      );

  /// Get eSIM orders (`GET /api/esim/orders`, operation `listEsimOrders`).
  ///
  /// [status]: The status of the eSIM orders: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED`, or `REQUIRE_ACTION` (orders that require action). One of: PENDING, COMPLETED, ARCHIVED, CANCELLED, REFUNDED, REQUIRE_ACTION.
  /// [limit]: The number of eSIM orders to return.
  Future<EsimOrdersResponse> list({String? status, int? limit, Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/orders',
        query: {
          'status': status,
          'limit': limit,
        },
        timeout: timeout,
        decode: EsimOrdersResponse.fromJson,
      );
}

/// Account balance. Reached through [Roamify.balance].
class BalanceResource {
  /// Used by [Roamify]; not meant to be created directly.
  BalanceResource(this._http);

  final RoamifyHttp _http;

  /// Get account balance (`GET /api/balance`, operation `getBalance`).
  Future<BalanceResponse> get({Duration? timeout}) => _http.request(
        'GET',
        '/api/balance',
        timeout: timeout,
        decode: BalanceResponse.fromJson,
      );
}

/// eSIM vouchers. Reached through [Roamify.vouchers].
class VouchersResource {
  /// Used by [Roamify]; not meant to be created directly.
  VouchersResource(this._http);

  final RoamifyHttp _http;

  /// Create vouchers (`POST /api/esim/vouchers`, operation `createVouchers`).
  ///
  /// [body]: a [CreateVouchersRequest] or a JSON map with its fields.
  Future<CreateVouchersResponse> create(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/esim/vouchers',
        body: body,
        timeout: timeout,
        decode: CreateVouchersResponse.fromJson,
      );

  /// Get vouchers (`GET /api/esim/vouchers`, operation `listVouchers`).
  ///
  /// [referenceId]: Return only the vouchers minted under this reference ID.
  /// [status]: Return only the vouchers in this status, in uppercase. One of: ACTIVE, REDEEMED, CANCELLED.
  /// [packageId]: Return only the vouchers for this package.
  /// [limit]: The maximum number of vouchers to return. A whole number of at least 1.
  Future<VouchersResponse> list(
          {String? referenceId, String? status, String? packageId, int? limit, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/esim/vouchers',
        query: {
          'referenceId': referenceId,
          'status': status,
          'packageId': packageId,
          'limit': limit,
        },
        timeout: timeout,
        decode: VouchersResponse.fromJson,
      );

  /// Get voucher (`GET /api/esim/voucher/{voucherId}`, operation `getVoucher`).
  ///
  /// [voucherId]: The ID of the voucher, as returned in the voucher's `id` field.
  Future<VoucherResponse> get(String voucherId, {Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/voucher/${RoamifyHttp.pathSegment(voucherId, 'voucherId')}',
        timeout: timeout,
        decode: VoucherResponse.fromJson,
      );

  /// Get voucher by code (`GET /api/esim/voucher/code/{code}`, operation `getVoucherByCode`).
  ///
  /// [code]: The voucher code.
  Future<VoucherResponse> getByCode(String code, {Duration? timeout}) => _http.request(
        'GET',
        '/api/esim/voucher/code/${RoamifyHttp.pathSegment(code, 'code')}',
        timeout: timeout,
        decode: VoucherResponse.fromJson,
      );

  /// Revoke voucher (`PUT /api/esim/voucher/{voucherId}/revoke`, operation `revokeVoucher`).
  ///
  /// [voucherId]: The ID of the voucher to revoke.
  Future<RevokeVoucherResponse> revoke(String voucherId, {Duration? timeout}) => _http.request(
        'PUT',
        '/api/esim/voucher/${RoamifyHttp.pathSegment(voucherId, 'voucherId')}/revoke',
        timeout: timeout,
        decode: RevokeVoucherResponse.fromJson,
      );
}

/// Refund requests. Reached through [Roamify.refunds].
class RefundsResource {
  /// Used by [Roamify]; not meant to be created directly.
  RefundsResource(this._http);

  final RoamifyHttp _http;

  /// Create a refund request (`POST /api/refund`, operation `createRefundRequest`).
  ///
  /// [body]: a [CreateRefundRequest] or a JSON map with its fields.
  Future<CreateRefundResponse> create(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/refund',
        body: body,
        timeout: timeout,
        decode: CreateRefundResponse.fromJson,
      );

  /// Create refund requests in bulk (`POST /api/refund/bulk`, operation `createBulkRefundRequests`).
  ///
  /// [body]: a [CreateBulkRefundRequest] or a JSON map with its fields.
  Future<BulkRefundResponse> createMany(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/refund/bulk',
        body: body,
        timeout: timeout,
        decode: BulkRefundResponse.fromJson,
      );

  /// Get a refund request (`GET /api/refund`, operation `getRefundRequest`).
  ///
  /// [refundId]: The request. Send exactly one of `refundId`, `esimId` or `iccid`. Send exactly one of `refundId`, `esimId` and `iccid`.
  /// [esimId]: Returns the newest request for that eSIM. Send exactly one of `refundId`, `esimId` and `iccid`.
  /// [iccid]: Returns the newest request for that ICCID. Send exactly one of `refundId`, `esimId` and `iccid`.
  Future<RefundRequestResponse> get({String? refundId, String? esimId, String? iccid, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/refund',
        query: {
          'refundId': refundId,
          'esimId': esimId,
          'iccid': iccid,
        },
        timeout: timeout,
        decode: RefundRequestResponse.fromJson,
      );

  /// List refund requests (`GET /api/refunds`, operation `listRefundRequests`).
  ///
  /// [status]: Only requests with this status. One of: PENDING, PROCESSING, REFUNDED, REJECTED, CANCELLED.
  /// [iccid]: Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`.
  /// [esimId]: Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`.
  /// [limit]: Page size, from 1 to 100.
  /// [cursor]: The `nextCursor` of the previous page.
  Future<RefundRequestsResponse> list(
          {String? status, String? iccid, String? esimId, int? limit, String? cursor, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/refunds',
        query: {
          'status': status,
          'iccid': iccid,
          'esimId': esimId,
          'limit': limit,
          'cursor': cursor,
        },
        timeout: timeout,
        decode: RefundRequestsResponse.fromJson,
      );

  /// Cancel a refund request (`PUT /api/refund/{refundId}/cancel`, operation `cancelRefundRequest`).
  ///
  /// [refundId]: The ID of the refund request.
  Future<RefundRequestResponse> cancel(String refundId, {Duration? timeout}) => _http.request(
        'PUT',
        '/api/refund/${RoamifyHttp.pathSegment(refundId, 'refundId')}/cancel',
        timeout: timeout,
        decode: RefundRequestResponse.fromJson,
      );
}

/// Travel insurance catalog, orders and policies. Reached through [Roamify.insurance].
class InsuranceResource {
  /// Used by [Roamify]; not meant to be created directly.
  InsuranceResource(this._http);

  final RoamifyHttp _http;

  /// Get insurance countries (`GET /api/insurance/countries`, operation `getInsuranceCountries`).
  ///
  /// [geography]: Filter countries by geography scope. Matching is case-insensitive. One of: local, regional, global.
  Future<InsuranceCountriesResponse> listCountries({String? geography, Duration? timeout}) => _http.request(
        'GET',
        '/api/insurance/countries',
        query: {
          'geography': geography,
        },
        timeout: timeout,
        decode: InsuranceCountriesResponse.fromJson,
      );

  /// Get insurance packages (`GET /api/insurance/packages`, operation `getInsurancePackages`).
  ///
  /// [geography]: The geography of the insurance packages. Matching is case-insensitive. One of: local, regional, global.
  /// [country]: Full country name filter. Use the `name` value from `GET /api/insurance/countries`.
  /// [countryCode]: ISO country code filter. Use the `code` value from `GET /api/insurance/countries`.
  /// [packageId]: The ID of a specific insurance package.
  /// [day]: The coverage duration in days. Only packages whose `day` matches exactly are returned.
  Future<InsurancePackagesResponse> listPackages(
          {String? geography, String? country, String? countryCode, String? packageId, int? day, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/insurance/packages',
        query: {
          'geography': geography,
          'country': country,
          'countryCode': countryCode,
          'packageId': packageId,
          'day': day,
        },
        timeout: timeout,
        decode: InsurancePackagesResponse.fromJson,
      );

  /// Get a single insurance package (`GET /api/insurance/package`, operation `getInsurancePackage`).
  ///
  /// [packageId]: Required. The ID of the insurance package you want to retrieve.
  Future<InsurancePackageResponse> getPackage({required String packageId, Duration? timeout}) => _http.request(
        'GET',
        '/api/insurance/package',
        query: {
          'packageId': packageId,
        },
        timeout: timeout,
        decode: InsurancePackageResponse.fromJson,
      );

  /// Create insurance order (`POST /api/insurance/order`, operation `createInsuranceOrder`).
  ///
  /// [body]: a [CreateInsuranceOrderRequest] or a JSON map with its fields.
  Future<InsuranceOrderResponse> createOrder(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/insurance/order',
        body: body,
        timeout: timeout,
        decode: InsuranceOrderResponse.fromJson,
      );

  /// Get insurance order (`GET /api/insurance/order`, operation `getInsuranceOrder`).
  ///
  /// [orderId]: The ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  /// [referenceId]: The reference ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  Future<InsuranceOrderResponse> getOrder({String? orderId, String? referenceId, Duration? timeout}) => _http.request(
        'GET',
        '/api/insurance/order',
        query: {
          'orderId': orderId,
          'referenceId': referenceId,
        },
        timeout: timeout,
        decode: InsuranceOrderResponse.fromJson,
      );

  /// Get insurance orders (`GET /api/insurance/orders`, operation `listInsuranceOrders`).
  ///
  /// [status]: The status of the insurance orders to return. Matching is exact and case-sensitive.
  /// [limit]: The number of insurance orders to return.
  Future<InsuranceOrdersResponse> listOrders({String? status, int? limit, Duration? timeout}) => _http.request(
        'GET',
        '/api/insurance/orders',
        query: {
          'status': status,
          'limit': limit,
        },
        timeout: timeout,
        decode: InsuranceOrdersResponse.fromJson,
      );

  /// Issue a reserved insurance policy to a named traveller (`POST /api/insurance/apply`, operation `applyInsurance`).
  ///
  /// [body]: a [ApplyInsuranceRequest] or a JSON map with its fields.
  Future<InsurancePolicyResponse> issuePolicy(Object body, {Duration? timeout}) => _http.request(
        'POST',
        '/api/insurance/apply',
        body: body,
        timeout: timeout,
        decode: InsurancePolicyResponse.fromJson,
      );

  /// Get insurance policy (`GET /api/insurance/policy`, operation `getInsurancePolicy`).
  ///
  /// [policyId]: Required. The ID of the insurance policy you want to retrieve.
  Future<InsurancePolicyResponse> getPolicy({required String policyId, Duration? timeout}) => _http.request(
        'GET',
        '/api/insurance/policy',
        query: {
          'policyId': policyId,
        },
        timeout: timeout,
        decode: InsurancePolicyResponse.fromJson,
      );

  /// Get insurance policies (`GET /api/insurance/policies`, operation `listInsurancePolicies`).
  ///
  /// [orderId]: Return only the policies reserved through this order.
  /// [status]: Only policies with this status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`.
  /// [limit]: The number of policies to return.
  Future<InsurancePoliciesResponse> listPolicies({String? orderId, String? status, int? limit, Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/insurance/policies',
        query: {
          'orderId': orderId,
          'status': status,
          'limit': limit,
        },
        timeout: timeout,
        decode: InsurancePoliciesResponse.fromJson,
      );
}

/// Currencies and exchange rates. Reached through [Roamify.rates].
class RatesResource {
  /// Used by [Roamify]; not meant to be created directly.
  RatesResource(this._http);

  final RoamifyHttp _http;

  /// Get supported currencies (`GET /api/currencies`, operation `getCurrencies`).
  Future<CurrenciesResponse> listCurrencies({Duration? timeout}) => _http.request(
        'GET',
        '/api/currencies',
        timeout: timeout,
        decode: CurrenciesResponse.fromJson,
      );

  /// Get exchange rates (`GET /api/rates`, operation `getExchangeRates`).
  ///
  /// [source]: The source currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted.
  /// [target]: The target currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted.
  /// [datetime]: The date and time for which you want the exchange rate, in ISO 8601 format. If not provided, the latest exchange rate is used. Do not combine with `from`, `to` or `interval`. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  /// [from]: The start date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  /// [to]: The end date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  /// [interval]: The interval for the historical data. Required when `from` or `to` is provided. One of: day, hour, minute.
  Future<ExchangeRatesResponse> get(
          {String? source,
          String? target,
          String? datetime,
          String? from,
          String? to,
          String? interval,
          Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/rates',
        query: {
          'source': source,
          'target': target,
          'datetime': datetime,
          'from': from,
          'to': to,
          'interval': interval,
        },
        timeout: timeout,
        decode: ExchangeRatesResponse.fromJson,
      );
}

/// Affiliate package catalog. Reached through [Roamify.affiliate].
class AffiliateResource {
  /// Used by [Roamify]; not meant to be created directly.
  AffiliateResource(this._http);

  final RoamifyHttp _http;

  /// List packages with your affiliate referral links (`GET /api/esim/{partnerSlug}/packages`, operation `getAffiliatePackages`).
  ///
  /// [partnerSlug]: Your dedicated unique name, assigned when you are onboarded.
  /// [countryCode]: Only destinations with this country code.
  /// [country]: Alias of `countryCode` (affiliates have always sent the code here). Used only when `countryCode` is absent.
  /// [code]: Only destinations whose network coverage includes this country code.
  /// [geography]: `local`, `regional` or `global`. One of: local, regional, global.
  /// [days]: Only packages valid for exactly this many days.
  /// [gbs]: Only packages with exactly this much data, in GB.
  /// [isUnlimited]: Send `true` to return only unlimited packages.
  /// [packageId]: Only the package with this ID.
  Future<AffiliatePackagesResponse> listLinks(String partnerSlug,
          {String? countryCode,
          String? country,
          String? code,
          String? geography,
          int? days,
          num? gbs,
          bool? isUnlimited,
          String? packageId,
          Duration? timeout}) =>
      _http.request(
        'GET',
        '/api/esim/${RoamifyHttp.pathSegment(partnerSlug, 'partnerSlug')}/packages',
        query: {
          'countryCode': countryCode,
          'country': country,
          'code': code,
          'geography': geography,
          'days': days,
          'gbs': gbs,
          'isUnlimited': isUnlimited,
          'packageId': packageId,
        },
        timeout: timeout,
        decode: AffiliatePackagesResponse.fromJson,
      );
}
