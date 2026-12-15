//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class OrdersApi {
  OrdersApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create eSIM order
  ///
  /// Creates an eSIM order. The response contains a dedicated `esimId` for each eSIM; use it (or the order's `referenceId`) with `POST /api/esim/apply` to generate the eSIM profile.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateEsimOrderRequest] createEsimOrderRequest (required):
  Future<Response> createEsimOrderWithHttpInfo(CreateEsimOrderRequest createEsimOrderRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/order';

    // ignore: prefer_final_locals
    Object? postBody = createEsimOrderRequest;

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

  /// Create eSIM order
  ///
  /// Creates an eSIM order. The response contains a dedicated `esimId` for each eSIM; use it (or the order's `referenceId`) with `POST /api/esim/apply` to generate the eSIM profile.
  ///
  /// Parameters:
  ///
  /// * [CreateEsimOrderRequest] createEsimOrderRequest (required):
  Future<EsimOrderResponse?> createEsimOrder(CreateEsimOrderRequest createEsimOrderRequest,) async {
    final response = await createEsimOrderWithHttpInfo(createEsimOrderRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimOrderResponse',) as EsimOrderResponse;
    
    }
    return null;
  }

  /// Create instant eSIM order
  ///
  /// Creates an eSIM order and returns the fulfilled eSIMs. There is no need to call `/api/esim/apply` with this endpoint. Set your request timeout to at least 60 seconds; depending on what you order, the fulfillment time can vary.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateEsimOrderRequest] createEsimOrderRequest (required):
  Future<Response> createInstantEsimOrderWithHttpInfo(CreateEsimOrderRequest createEsimOrderRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/order/instant';

    // ignore: prefer_final_locals
    Object? postBody = createEsimOrderRequest;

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

  /// Create instant eSIM order
  ///
  /// Creates an eSIM order and returns the fulfilled eSIMs. There is no need to call `/api/esim/apply` with this endpoint. Set your request timeout to at least 60 seconds; depending on what you order, the fulfillment time can vary.
  ///
  /// Parameters:
  ///
  /// * [CreateEsimOrderRequest] createEsimOrderRequest (required):
  Future<InstantEsimOrderResponse?> createInstantEsimOrder(CreateEsimOrderRequest createEsimOrderRequest,) async {
    final response = await createInstantEsimOrderWithHttpInfo(createEsimOrderRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InstantEsimOrderResponse',) as InstantEsimOrderResponse;
    
    }
    return null;
  }

  /// Create top-up order
  ///
  /// Creates a top-up order for an existing eSIM. Top-up works only for eSIMs that support top-up (`withTopUp = true`). Get compatible packages first with `GET /api/esim/topup/packages`. If the eSIM does not support top-ups the API answers `500` \"eSIM topup is unavailable for this eSIM\"; do not retry it.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateTopUpOrderRequest] createTopUpOrderRequest (required):
  Future<Response> createTopUpOrderWithHttpInfo(CreateTopUpOrderRequest createTopUpOrderRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/order/topup';

    // ignore: prefer_final_locals
    Object? postBody = createTopUpOrderRequest;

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

  /// Create top-up order
  ///
  /// Creates a top-up order for an existing eSIM. Top-up works only for eSIMs that support top-up (`withTopUp = true`). Get compatible packages first with `GET /api/esim/topup/packages`. If the eSIM does not support top-ups the API answers `500` \"eSIM topup is unavailable for this eSIM\"; do not retry it.
  ///
  /// Parameters:
  ///
  /// * [CreateTopUpOrderRequest] createTopUpOrderRequest (required):
  Future<EsimOrderResponse?> createTopUpOrder(CreateTopUpOrderRequest createTopUpOrderRequest,) async {
    final response = await createTopUpOrderWithHttpInfo(createTopUpOrderRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimOrderResponse',) as EsimOrderResponse;
    
    }
    return null;
  }

  /// Get eSIM order
  ///
  /// Returns a specific eSIM order. You are required to provide either `orderId` or `referenceId` as a query parameter.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] orderId:
  ///   The ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  ///
  /// * [String] referenceId:
  ///   The reference ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  Future<Response> getEsimOrderWithHttpInfo({ String? orderId, String? referenceId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/order';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (orderId != null) {
      queryParams.addAll(_queryParams('', 'orderId', orderId));
    }
    if (referenceId != null) {
      queryParams.addAll(_queryParams('', 'referenceId', referenceId));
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

  /// Get eSIM order
  ///
  /// Returns a specific eSIM order. You are required to provide either `orderId` or `referenceId` as a query parameter.
  ///
  /// Parameters:
  ///
  /// * [String] orderId:
  ///   The ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  ///
  /// * [String] referenceId:
  ///   The reference ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  Future<EsimOrderResponse?> getEsimOrder({ String? orderId, String? referenceId, }) async {
    final response = await getEsimOrderWithHttpInfo( orderId: orderId, referenceId: referenceId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimOrderResponse',) as EsimOrderResponse;
    
    }
    return null;
  }

  /// Get eSIM orders
  ///
  /// Returns a list of eSIM orders. There are no required parameters for this endpoint.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   The status of the eSIM orders: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED`, or `REQUIRE_ACTION` (orders that require action).
  ///
  /// * [int] limit:
  ///   The number of eSIM orders to return.
  Future<Response> listEsimOrdersWithHttpInfo({ String? status, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/orders';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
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

  /// Get eSIM orders
  ///
  /// Returns a list of eSIM orders. There are no required parameters for this endpoint.
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   The status of the eSIM orders: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED`, or `REQUIRE_ACTION` (orders that require action).
  ///
  /// * [int] limit:
  ///   The number of eSIM orders to return.
  Future<EsimOrdersResponse?> listEsimOrders({ String? status, int? limit, }) async {
    final response = await listEsimOrdersWithHttpInfo( status: status, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimOrdersResponse',) as EsimOrdersResponse;
    
    }
    return null;
  }
}
