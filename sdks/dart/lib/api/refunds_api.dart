//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class RefundsApi {
  RefundsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Cancel a refund request
  ///
  /// Withdraws a refund request. Only a request that is still `PENDING` can be cancelled. You can submit a new request for the same eSIM afterwards.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] refundId (required):
  ///   The ID of the refund request.
  Future<Response> cancelRefundRequestWithHttpInfo(String refundId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/refund/{refundId}/cancel'
      .replaceAll('{refundId}', refundId);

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

  /// Cancel a refund request
  ///
  /// Withdraws a refund request. Only a request that is still `PENDING` can be cancelled. You can submit a new request for the same eSIM afterwards.
  ///
  /// Parameters:
  ///
  /// * [String] refundId (required):
  ///   The ID of the refund request.
  Future<RefundRequestResponse?> cancelRefundRequest(String refundId,) async {
    final response = await cancelRefundRequestWithHttpInfo(refundId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RefundRequestResponse',) as RefundRequestResponse;
    
    }
    return null;
  }

  /// Create refund requests in bulk
  ///
  /// Requests refunds for several eSIMs in one call. A bad entry fails the whole call with `400`, and nothing is created. Entries that are valid but refused individually (for example an eSIM that already has an open request) are reported in the results instead, one result per entry in the order you sent them.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateBulkRefundRequest] createBulkRefundRequest (required):
  Future<Response> createBulkRefundRequestsWithHttpInfo(CreateBulkRefundRequest createBulkRefundRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/refund/bulk';

    // ignore: prefer_final_locals
    Object? postBody = createBulkRefundRequest;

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

  /// Create refund requests in bulk
  ///
  /// Requests refunds for several eSIMs in one call. A bad entry fails the whole call with `400`, and nothing is created. Entries that are valid but refused individually (for example an eSIM that already has an open request) are reported in the results instead, one result per entry in the order you sent them.
  ///
  /// Parameters:
  ///
  /// * [CreateBulkRefundRequest] createBulkRefundRequest (required):
  Future<BulkRefundResponse?> createBulkRefundRequests(CreateBulkRefundRequest createBulkRefundRequest,) async {
    final response = await createBulkRefundRequestsWithHttpInfo(createBulkRefundRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'BulkRefundResponse',) as BulkRefundResponse;
    
    }
    return null;
  }

  /// Create a refund request
  ///
  /// Asks Roamify support to refund one eSIM of one of your orders. Support reviews the request and the refund happens only after it is approved; submitting a request never moves money by itself and does not revoke the eSIM. An eSIM can have one open request at a time.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateRefundRequest] createRefundRequest (required):
  Future<Response> createRefundRequestWithHttpInfo(CreateRefundRequest createRefundRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/refund';

    // ignore: prefer_final_locals
    Object? postBody = createRefundRequest;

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

  /// Create a refund request
  ///
  /// Asks Roamify support to refund one eSIM of one of your orders. Support reviews the request and the refund happens only after it is approved; submitting a request never moves money by itself and does not revoke the eSIM. An eSIM can have one open request at a time.
  ///
  /// Parameters:
  ///
  /// * [CreateRefundRequest] createRefundRequest (required):
  Future<CreateRefundResponse?> createRefundRequest(CreateRefundRequest createRefundRequest,) async {
    final response = await createRefundRequestWithHttpInfo(createRefundRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CreateRefundResponse',) as CreateRefundResponse;
    
    }
    return null;
  }

  /// Get a refund request
  ///
  /// Returns one refund request. Send exactly one of `refundId`, `esimId` or `iccid`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] refundId:
  ///   The request. Send exactly one of `refundId`, `esimId` or `iccid`. Send exactly one of `refundId`, `esimId` and `iccid`.
  ///
  /// * [String] esimId:
  ///   Returns the newest request for that eSIM. Send exactly one of `refundId`, `esimId` and `iccid`.
  ///
  /// * [String] iccid:
  ///   Returns the newest request for that ICCID. Send exactly one of `refundId`, `esimId` and `iccid`.
  Future<Response> getRefundRequestWithHttpInfo({ String? refundId, String? esimId, String? iccid, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/refund';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (refundId != null) {
      queryParams.addAll(_queryParams('', 'refundId', refundId));
    }
    if (esimId != null) {
      queryParams.addAll(_queryParams('', 'esimId', esimId));
    }
    if (iccid != null) {
      queryParams.addAll(_queryParams('', 'iccid', iccid));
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

  /// Get a refund request
  ///
  /// Returns one refund request. Send exactly one of `refundId`, `esimId` or `iccid`.
  ///
  /// Parameters:
  ///
  /// * [String] refundId:
  ///   The request. Send exactly one of `refundId`, `esimId` or `iccid`. Send exactly one of `refundId`, `esimId` and `iccid`.
  ///
  /// * [String] esimId:
  ///   Returns the newest request for that eSIM. Send exactly one of `refundId`, `esimId` and `iccid`.
  ///
  /// * [String] iccid:
  ///   Returns the newest request for that ICCID. Send exactly one of `refundId`, `esimId` and `iccid`.
  Future<RefundRequestResponse?> getRefundRequest({ String? refundId, String? esimId, String? iccid, }) async {
    final response = await getRefundRequestWithHttpInfo( refundId: refundId, esimId: esimId, iccid: iccid, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RefundRequestResponse',) as RefundRequestResponse;
    
    }
    return null;
  }

  /// List refund requests
  ///
  /// Lists your refund requests, newest first. All query parameters are optional. When `nextCursor` is not `null`, send it back as `cursor` to get the next page.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RefundStatus] status:
  ///   Only requests with this status.
  ///
  /// * [String] iccid:
  ///   Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`.
  ///
  /// * [String] esimId:
  ///   Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`.
  ///
  /// * [int] limit:
  ///   Page size, from 1 to 100.
  ///
  /// * [String] cursor:
  ///   The `nextCursor` of the previous page.
  Future<Response> listRefundRequestsWithHttpInfo({ RefundStatus? status, String? iccid, String? esimId, int? limit, String? cursor, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/refunds';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (iccid != null) {
      queryParams.addAll(_queryParams('', 'iccid', iccid));
    }
    if (esimId != null) {
      queryParams.addAll(_queryParams('', 'esimId', esimId));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (cursor != null) {
      queryParams.addAll(_queryParams('', 'cursor', cursor));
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

  /// List refund requests
  ///
  /// Lists your refund requests, newest first. All query parameters are optional. When `nextCursor` is not `null`, send it back as `cursor` to get the next page.
  ///
  /// Parameters:
  ///
  /// * [RefundStatus] status:
  ///   Only requests with this status.
  ///
  /// * [String] iccid:
  ///   Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`.
  ///
  /// * [String] esimId:
  ///   Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`.
  ///
  /// * [int] limit:
  ///   Page size, from 1 to 100.
  ///
  /// * [String] cursor:
  ///   The `nextCursor` of the previous page.
  Future<RefundRequestsResponse?> listRefundRequests({ RefundStatus? status, String? iccid, String? esimId, int? limit, String? cursor, }) async {
    final response = await listRefundRequestsWithHttpInfo( status: status, iccid: iccid, esimId: esimId, limit: limit, cursor: cursor, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RefundRequestsResponse',) as RefundRequestsResponse;
    
    }
    return null;
  }
}
