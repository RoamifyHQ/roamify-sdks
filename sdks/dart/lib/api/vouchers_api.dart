//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class VouchersApi {
  VouchersApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create vouchers
  ///
  /// Mints a batch of redeemable voucher codes, each backed by a real eSIM bundle created up front. Always send a `referenceId`: creating vouchers is not idempotent on its own, and a repeat of a batch that already landed is rejected with `409`. `quantity` can come back lower than `requestedQuantity` if the batch stopped part-way; compare the two on every response and mint the shortfall as a new batch with a new `referenceId`. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateVouchersRequest] createVouchersRequest (required):
  Future<Response> createVouchersWithHttpInfo(CreateVouchersRequest createVouchersRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/vouchers';

    // ignore: prefer_final_locals
    Object? postBody = createVouchersRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create vouchers
  ///
  /// Mints a batch of redeemable voucher codes, each backed by a real eSIM bundle created up front. Always send a `referenceId`: creating vouchers is not idempotent on its own, and a repeat of a batch that already landed is rejected with `409`. `quantity` can come back lower than `requestedQuantity` if the batch stopped part-way; compare the two on every response and mint the shortfall as a new batch with a new `referenceId`. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Parameters:
  ///
  /// * [CreateVouchersRequest] createVouchersRequest (required):
  Future<CreateVouchersResponse?> createVouchers(CreateVouchersRequest createVouchersRequest,) async {
    final response = await createVouchersWithHttpInfo(createVouchersRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CreateVouchersResponse',) as CreateVouchersResponse;
    
    }
    return null;
  }

  /// Get voucher
  ///
  /// Returns a single voucher by its ID. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] voucherId (required):
  ///   The ID of the voucher, as returned in the voucher's `id` field.
  Future<Response> getVoucherWithHttpInfo(String voucherId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/voucher/{voucherId}'
      .replaceAll('{voucherId}', voucherId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get voucher
  ///
  /// Returns a single voucher by its ID. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Parameters:
  ///
  /// * [String] voucherId (required):
  ///   The ID of the voucher, as returned in the voucher's `id` field.
  Future<VoucherResponse?> getVoucher(String voucherId,) async {
    final response = await getVoucherWithHttpInfo(voucherId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'VoucherResponse',) as VoucherResponse;
    
    }
    return null;
  }

  /// Get voucher by code
  ///
  /// Looks a voucher up by the code you handed out. The code is normalised before it is matched: trimmed, upper-cased, and every character that is not a letter or digit is stripped, so `r7k2-m9qx-4b1d` and `R7K2M9QX4B1D` resolve to the same voucher. After normalisation the code must be exactly 12 alphanumeric characters; anything else is reported as `404`. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] code (required):
  ///   The voucher code.
  Future<Response> getVoucherByCodeWithHttpInfo(String code,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/voucher/code/{code}'
      .replaceAll('{code}', code);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get voucher by code
  ///
  /// Looks a voucher up by the code you handed out. The code is normalised before it is matched: trimmed, upper-cased, and every character that is not a letter or digit is stripped, so `r7k2-m9qx-4b1d` and `R7K2M9QX4B1D` resolve to the same voucher. After normalisation the code must be exactly 12 alphanumeric characters; anything else is reported as `404`. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Parameters:
  ///
  /// * [String] code (required):
  ///   The voucher code.
  Future<VoucherResponse?> getVoucherByCode(String code,) async {
    final response = await getVoucherByCodeWithHttpInfo(code,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'VoucherResponse',) as VoucherResponse;
    
    }
    return null;
  }

  /// Get vouchers
  ///
  /// Returns your vouchers, newest first (sorted by `createdAt` descending). `limit` is applied after sorting; omitting `limit` returns every matching voucher. This endpoint is not paginated; if you mint large volumes, filter by `referenceId` per batch. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] referenceId:
  ///   Return only the vouchers minted under this reference ID.
  ///
  /// * [String] status:
  ///   Return only the vouchers in this status, in uppercase.
  ///
  /// * [String] packageId:
  ///   Return only the vouchers for this package.
  ///
  /// * [int] limit:
  ///   The maximum number of vouchers to return. A whole number of at least 1.
  Future<Response> listVouchersWithHttpInfo({ String? referenceId, String? status, String? packageId, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/vouchers';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (referenceId != null) {
      queryParams.addAll(_queryParams('', 'referenceId', referenceId));
    }
    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (packageId != null) {
      queryParams.addAll(_queryParams('', 'packageId', packageId));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get vouchers
  ///
  /// Returns your vouchers, newest first (sorted by `createdAt` descending). `limit` is applied after sorting; omitting `limit` returns every matching voucher. This endpoint is not paginated; if you mint large volumes, filter by `referenceId` per batch. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Parameters:
  ///
  /// * [String] referenceId:
  ///   Return only the vouchers minted under this reference ID.
  ///
  /// * [String] status:
  ///   Return only the vouchers in this status, in uppercase.
  ///
  /// * [String] packageId:
  ///   Return only the vouchers for this package.
  ///
  /// * [int] limit:
  ///   The maximum number of vouchers to return. A whole number of at least 1.
  Future<VouchersResponse?> listVouchers({ String? referenceId, String? status, String? packageId, int? limit, }) async {
    final response = await listVouchersWithHttpInfo( referenceId: referenceId, status: status, packageId: packageId, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'VouchersResponse',) as VouchersResponse;
    
    }
    return null;
  }

  /// Revoke voucher
  ///
  /// Cancels a voucher and the eSIM behind it. Use it for a code that was distributed by mistake, leaked, or is no longer wanted. Revoking is permanent. Only `ACTIVE` vouchers can be revoked. No request body is required. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] voucherId (required):
  ///   The ID of the voucher to revoke.
  Future<Response> revokeVoucherWithHttpInfo(String voucherId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/voucher/{voucherId}/revoke'
      .replaceAll('{voucherId}', voucherId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Revoke voucher
  ///
  /// Cancels a voucher and the eSIM behind it. Use it for a code that was distributed by mistake, leaked, or is no longer wanted. Revoking is permanent. Only `ACTIVE` vouchers can be revoked. No request body is required. Selected partners only: voucher endpoints are enabled per API key; if the feature is not enabled on your key, every voucher endpoint returns `403`.
  ///
  /// Parameters:
  ///
  /// * [String] voucherId (required):
  ///   The ID of the voucher to revoke.
  Future<RevokeVoucherResponse?> revokeVoucher(String voucherId,) async {
    final response = await revokeVoucherWithHttpInfo(voucherId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RevokeVoucherResponse',) as RevokeVoucherResponse;
    
    }
    return null;
  }
}
