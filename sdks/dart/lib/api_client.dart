//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class ApiClient {
  ApiClient({this.basePath = 'https://api.getroamify.com', this.authentication,});

  final String basePath;
  final Authentication? authentication;

  var _client = Client();
  final _defaultHeaderMap = <String, String>{};

  /// Returns the current HTTP [Client] instance to use in this class.
  ///
  /// The return value is guaranteed to never be null.
  Client get client => _client;

  /// Requests to use a new HTTP [Client] in this class.
  set client(Client newClient) {
    _client = newClient;
  }

  Map<String, String> get defaultHeaderMap => _defaultHeaderMap;

  void addDefaultHeader(String key, String value) {
     _defaultHeaderMap[key] = value;
  }

  // We don't use a Map<String, String> for queryParams.
  // If collectionFormat is 'multi', a key might appear multiple times.
  Future<Response> invokeAPI(
    String path,
    String method,
    List<QueryParam> queryParams,
    Object? body,
    Map<String, String> headerParams,
    Map<String, String> formParams,
    String? contentType,
  ) async {
    await authentication?.applyToParams(queryParams, headerParams);

    headerParams.addAll(_defaultHeaderMap);
    if (contentType != null) {
      headerParams['Content-Type'] = contentType;
    }

    final urlEncodedQueryParams = queryParams.map((param) => '$param');
    final queryString = urlEncodedQueryParams.isNotEmpty ? '?${urlEncodedQueryParams.join('&')}' : '';
    final uri = Uri.parse('$basePath$path$queryString');

    try {
      // Special case for uploading a single file which isn't a 'multipart/form-data'.
      if (
        body is MultipartFile && (contentType == null ||
        !contentType.toLowerCase().startsWith('multipart/form-data'))
      ) {
        final request = StreamedRequest(method, uri);
        request.headers.addAll(headerParams);
        request.contentLength = body.length;
        body.finalize().listen(
          request.sink.add,
          onDone: request.sink.close,
          // ignore: avoid_types_on_closure_parameters
          onError: (Object error, StackTrace trace) => request.sink.close(),
          cancelOnError: true,
        );
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      if (body is MultipartRequest) {
        final request = MultipartRequest(method, uri);
        request.fields.addAll(body.fields);
        request.files.addAll(body.files);
        request.headers.addAll(body.headers);
        request.headers.addAll(headerParams);
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      final msgBody = contentType == 'application/x-www-form-urlencoded'
        ? formParams
        : await serializeAsync(body);
      final nullableHeaderParams = headerParams.isEmpty ? null : headerParams;

      switch(method) {
        case 'POST': return await _client.post(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'PUT': return await _client.put(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'DELETE': return await _client.delete(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'PATCH': return await _client.patch(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'HEAD': return await _client.head(uri, headers: nullableHeaderParams,);
        case 'GET': return await _client.get(uri, headers: nullableHeaderParams,);
      }
    } on SocketException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Socket operation failed: $method $path',
        error,
        trace,
      );
    } on TlsException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'TLS/SSL communication failed: $method $path',
        error,
        trace,
      );
    } on IOException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'I/O operation failed: $method $path',
        error,
        trace,
      );
    } on ClientException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'HTTP connection failed: $method $path',
        error,
        trace,
      );
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Exception occurred: $method $path',
        error,
        trace,
      );
    }

    throw ApiException(
      HttpStatus.badRequest,
      'Invalid HTTP operation: $method $path',
    );
  }

  Future<dynamic> deserializeAsync(String value, String targetType, {bool growable = false,}) async =>
    // ignore: deprecated_member_use_from_same_package
    deserialize(value, targetType, growable: growable);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use deserializeAsync() instead.')
  dynamic deserialize(String value, String targetType, {bool growable = false,}) {
    // Remove all spaces. Necessary for regular expressions as well.
    targetType = targetType.replaceAll(' ', ''); // ignore: parameter_assignments

    // If the expected target type is String, nothing to do...
    return targetType == 'String'
      ? value
      : fromJson(json.decode(value), targetType, growable: growable);
  }

  // ignore: deprecated_member_use_from_same_package
  Future<String> serializeAsync(Object? value) async => serialize(value);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use serializeAsync() instead.')
  String serialize(Object? value) => value == null ? '' : json.encode(value);

  /// Returns a native instance of an OpenAPI class matching the [specified type][targetType].
  static dynamic fromJson(dynamic value, String targetType, {bool growable = false,}) {
    try {
      switch (targetType) {
        case 'String':
          return value is String ? value : value.toString();
        case 'int':
          return value is int ? value : int.parse('$value');
        case 'double':
          return value is double ? value : double.parse('$value');
        case 'bool':
          if (value is bool) {
            return value;
          }
          final valueString = '$value'.toLowerCase();
          return valueString == 'true' || valueString == '1';
        case 'DateTime':
          return value is DateTime ? value : DateTime.tryParse(value);
        case 'AffiliateCountry':
          return AffiliateCountry.fromJson(value);
        case 'AffiliateOrderEvent':
          return AffiliateOrderEvent.fromJson(value);
        case 'AffiliateOrderEventData':
          return AffiliateOrderEventData.fromJson(value);
        case 'AffiliateOrderEventDataOrderData':
          return AffiliateOrderEventDataOrderData.fromJson(value);
        case 'AffiliateOrderEventDataOrderDataOrderItemsInner':
          return AffiliateOrderEventDataOrderDataOrderItemsInner.fromJson(value);
        case 'AffiliatePackage':
          return AffiliatePackage.fromJson(value);
        case 'AffiliatePackagesData':
          return AffiliatePackagesData.fromJson(value);
        case 'AffiliatePackagesResponse':
          return AffiliatePackagesResponse.fromJson(value);
        case 'Apn':
          return Apn.fromJson(value);
        case 'ApplyEsimProfileRequest':
          return ApplyEsimProfileRequest.fromJson(value);
        case 'ApplyEsimProfileResponse':
          return ApplyEsimProfileResponse.fromJson(value);
        case 'ApplyInsuranceRequest':
          return ApplyInsuranceRequest.fromJson(value);
        case 'Balance':
          return Balance.fromJson(value);
        case 'BalanceResponse':
          return BalanceResponse.fromJson(value);
        case 'BulkRefundData':
          return BulkRefundData.fromJson(value);
        case 'BulkRefundEntry':
          return BulkRefundEntry.fromJson(value);
        case 'BulkRefundError':
          return BulkRefundError.fromJson(value);
        case 'BulkRefundResponse':
          return BulkRefundResponse.fromJson(value);
        case 'BulkRefundResult':
          return BulkRefundResult.fromJson(value);
        case 'BulkRefundSummary':
          return BulkRefundSummary.fromJson(value);
        case 'CompatibleDevice':
          return CompatibleDevice.fromJson(value);
        case 'CompatibleDevicesResponse':
          return CompatibleDevicesResponse.fromJson(value);
        case 'CreateBulkRefundRequest':
          return CreateBulkRefundRequest.fromJson(value);
        case 'CreateEsimLinkRequest':
          return CreateEsimLinkRequest.fromJson(value);
        case 'CreateEsimOrderRequest':
          return CreateEsimOrderRequest.fromJson(value);
        case 'CreateInsuranceOrderItem':
          return CreateInsuranceOrderItem.fromJson(value);
        case 'CreateInsuranceOrderRequest':
          return CreateInsuranceOrderRequest.fromJson(value);
        case 'CreateRefundRequest':
          return CreateRefundRequest.fromJson(value);
        case 'CreateRefundResponse':
          return CreateRefundResponse.fromJson(value);
        case 'CreateTopUpOrderRequest':
          return CreateTopUpOrderRequest.fromJson(value);
        case 'CreateVouchersData':
          return CreateVouchersData.fromJson(value);
        case 'CreateVouchersRequest':
          return CreateVouchersRequest.fromJson(value);
        case 'CreateVouchersResponse':
          return CreateVouchersResponse.fromJson(value);
        case 'CreatedRefundRequest':
          return CreatedRefundRequest.fromJson(value);
        case 'CurrenciesResponse':
          return CurrenciesResponse.fromJson(value);
        case 'Currency':
          return Currency.fromJson(value);
        case 'ErrorResponse':
          return ErrorResponse.fromJson(value);
        case 'Esim':
          return Esim.fromJson(value);
        case 'EsimCallInfo':
          return EsimCallInfo.fromJson(value);
        case 'EsimCountriesData':
          return EsimCountriesData.fromJson(value);
        case 'EsimCountriesResponse':
          return EsimCountriesResponse.fromJson(value);
        case 'EsimCountry':
          return EsimCountry.fromJson(value);
        case 'EsimCountryPackages':
          return EsimCountryPackages.fromJson(value);
        case 'EsimDataInfo':
          return EsimDataInfo.fromJson(value);
        case 'EsimDataUsage':
          return EsimDataUsage.fromJson(value);
        case 'EsimEvent':
          return EsimEvent.fromJson(value);
        case 'EsimEvents':
          return EsimEvents.fromJson(value);
        case 'EsimLink':
          return EsimLink.fromJson(value);
        case 'EsimLinkResponse':
          return EsimLinkResponse.fromJson(value);
        case 'EsimLocation':
          return EsimLocation.fromJson(value);
        case 'EsimOrder':
          return EsimOrder.fromJson(value);
        case 'EsimOrderRecovery':
          return EsimOrderRecovery.fromJson(value);
        case 'EsimOrderResponse':
          return EsimOrderResponse.fromJson(value);
        case 'EsimOrdersData':
          return EsimOrdersData.fromJson(value);
        case 'EsimOrdersResponse':
          return EsimOrdersResponse.fromJson(value);
        case 'EsimPackage':
          return EsimPackage.fromJson(value);
        case 'EsimPackageSocials':
          return EsimPackageSocials.fromJson(value);
        case 'EsimPackagesData':
          return EsimPackagesData.fromJson(value);
        case 'EsimPackagesHistoryResponse':
          return EsimPackagesHistoryResponse.fromJson(value);
        case 'EsimPackagesResponse':
          return EsimPackagesResponse.fromJson(value);
        case 'EsimProfile':
          return EsimProfile.fromJson(value);
        case 'EsimResponse':
          return EsimResponse.fromJson(value);
        case 'EsimSmsInfo':
          return EsimSmsInfo.fromJson(value);
        case 'EsimStatusEvent':
          return EsimStatusEvent.fromJson(value);
        case 'EsimStatusEventData':
          return EsimStatusEventData.fromJson(value);
        case 'EsimUsage':
          return EsimUsage.fromJson(value);
        case 'EsimUsageDetails':
          return EsimUsageDetails.fromJson(value);
        case 'EsimUsageDetailsResponse':
          return EsimUsageDetailsResponse.fromJson(value);
        case 'EsimUsageEvent':
          return EsimUsageEvent.fromJson(value);
        case 'EsimUsageEventData':
          return EsimUsageEventData.fromJson(value);
        case 'EsimUsageEventDataUsageData':
          return EsimUsageEventDataUsageData.fromJson(value);
        case 'EsimUsageEventDataUsageListInner':
          return EsimUsageEventDataUsageListInner.fromJson(value);
        case 'EsimUsageResponse':
          return EsimUsageResponse.fromJson(value);
        case 'EsimsByReferenceData':
          return EsimsByReferenceData.fromJson(value);
        case 'EsimsResponse':
          return EsimsResponse.fromJson(value);
        case 'ExchangeRate':
          return ExchangeRate.fromJson(value);
        case 'ExchangeRatesResponse':
          return ExchangeRatesResponse.fromJson(value);
        case 'HealthResponse':
          return HealthResponse.fromJson(value);
        case 'InstantEsimOrder':
          return InstantEsimOrder.fromJson(value);
        case 'InstantEsimOrderError':
          return InstantEsimOrderError.fromJson(value);
        case 'InstantEsimOrderResponse':
          return InstantEsimOrderResponse.fromJson(value);
        case 'InsuranceCountriesData':
          return InsuranceCountriesData.fromJson(value);
        case 'InsuranceCountriesResponse':
          return InsuranceCountriesResponse.fromJson(value);
        case 'InsuranceCountry':
          return InsuranceCountry.fromJson(value);
        case 'InsuranceInsurer':
          return InsuranceInsurer.fromJson(value);
        case 'InsuranceOrder':
          return InsuranceOrder.fromJson(value);
        case 'InsuranceOrderItem':
          return InsuranceOrderItem.fromJson(value);
        case 'InsuranceOrderResponse':
          return InsuranceOrderResponse.fromJson(value);
        case 'InsuranceOrdersData':
          return InsuranceOrdersData.fromJson(value);
        case 'InsuranceOrdersResponse':
          return InsuranceOrdersResponse.fromJson(value);
        case 'InsurancePackage':
          return InsurancePackage.fromJson(value);
        case 'InsurancePackageResponse':
          return InsurancePackageResponse.fromJson(value);
        case 'InsurancePackagesData':
          return InsurancePackagesData.fromJson(value);
        case 'InsurancePackagesResponse':
          return InsurancePackagesResponse.fromJson(value);
        case 'InsurancePoliciesData':
          return InsurancePoliciesData.fromJson(value);
        case 'InsurancePoliciesResponse':
          return InsurancePoliciesResponse.fromJson(value);
        case 'InsurancePolicy':
          return InsurancePolicy.fromJson(value);
        case 'InsurancePolicyCoverage':
          return InsurancePolicyCoverage.fromJson(value);
        case 'InsurancePolicyDocument':
          return InsurancePolicyDocument.fromJson(value);
        case 'InsurancePolicyResponse':
          return InsurancePolicyResponse.fromJson(value);
        case 'InsuranceProduct':
          return InsuranceProduct.fromJson(value);
        case 'InsuranceRequirements':
          return InsuranceRequirements.fromJson(value);
        case 'OrderItem':
          return OrderItem.fromJson(value);
        case 'OrderItemInput':
          return OrderItemInput.fromJson(value);
        case 'PackageRequirements':
          return PackageRequirements.fromJson(value);
        case 'Pagination':
          return Pagination.fromJson(value);
        case 'PartnerBalanceEvent':
          return PartnerBalanceEvent.fromJson(value);
        case 'PartnerBalanceEventData':
          return PartnerBalanceEventData.fromJson(value);
        case 'RefundError':
          return RefundError.fromJson(value);
        case 'RefundEvent':
          return RefundEvent.fromJson(value);
        case 'RefundEventData':
          return RefundEventData.fromJson(value);
        case 'RefundHistoryEntry':
          return RefundHistoryEntry.fromJson(value);
        case 'RefundIssue':
          return RefundIssue.fromJson(value);
        case 'RefundItem':
          return RefundItem.fromJson(value);
        case 'RefundReason':
          return RefundReasonTypeTransformer().decode(value);
        case 'RefundRequest':
          return RefundRequest.fromJson(value);
        case 'RefundRequestList':
          return RefundRequestList.fromJson(value);
        case 'RefundRequestResponse':
          return RefundRequestResponse.fromJson(value);
        case 'RefundRequestsResponse':
          return RefundRequestsResponse.fromJson(value);
        case 'RefundStatus':
          return RefundStatusTypeTransformer().decode(value);
        case 'RefundTracking':
          return RefundTracking.fromJson(value);
        case 'RefundTransaction':
          return RefundTransaction.fromJson(value);
        case 'RevokeVoucherResponse':
          return RevokeVoucherResponse.fromJson(value);
        case 'RevokedVoucher':
          return RevokedVoucher.fromJson(value);
        case 'SendEsimSmsRequest':
          return SendEsimSmsRequest.fromJson(value);
        case 'SendEsimSmsResponse':
          return SendEsimSmsResponse.fromJson(value);
        case 'Signal':
          return Signal.fromJson(value);
        case 'SocialAppAvailability':
          return SocialAppAvailability.fromJson(value);
        case 'Throttle':
          return Throttle.fromJson(value);
        case 'TopUpPackage':
          return TopUpPackage.fromJson(value);
        case 'TopUpPackageCall':
          return TopUpPackageCall.fromJson(value);
        case 'TopUpPackageData':
          return TopUpPackageData.fromJson(value);
        case 'TopUpPackageSms':
          return TopUpPackageSms.fromJson(value);
        case 'TopUpPackagesResponse':
          return TopUpPackagesResponse.fromJson(value);
        case 'Voucher':
          return Voucher.fromJson(value);
        case 'VoucherResponse':
          return VoucherResponse.fromJson(value);
        case 'VouchersData':
          return VouchersData.fromJson(value);
        case 'VouchersResponse':
          return VouchersResponse.fromJson(value);
        case 'WebhookAck':
          return WebhookAck.fromJson(value);
        default:
          dynamic match;
          if (value is List && (match = _regList.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toList(growable: growable);
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toSet();
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)?.group(1)) != null) {
            return Map<String, dynamic>.fromIterables(
              value.keys.cast<String>(),
              value.values.map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,)),
            );
          }
      }
    } on Exception catch (error, trace) {
      throw ApiException.withInner(HttpStatus.internalServerError, 'Exception during deserialization.', error, trace,);
    }
    throw ApiException(HttpStatus.internalServerError, 'Could not find a suitable class for deserialization',);
  }
}

/// Primarily intended for use in an isolate.
class DeserializationMessage {
  const DeserializationMessage({
    required this.json,
    required this.targetType,
    this.growable = false,
  });

  /// The JSON value to deserialize.
  final String json;

  /// Target type to deserialize to.
  final String targetType;

  /// Whether to make deserialized lists or maps growable.
  final bool growable;
}

/// Primarily intended for use in an isolate.
Future<dynamic> decodeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : json.decode(message.json);
}

/// Primarily intended for use in an isolate.
Future<dynamic> deserializeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : ApiClient.fromJson(
        json.decode(message.json),
        targetType,
        growable: message.growable,
      );
}

/// Primarily intended for use in an isolate.
Future<String> serializeAsync(Object? value) async => value == null ? '' : json.encode(value);
