//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class InsuranceApi {
  InsuranceApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Apply insurance
  ///
  /// Issues a reserved policy against a named traveller. `dateOfBirth`, `idNumber`, `passportNumber` and (via `phoneNumber`) `mobile` are governed by the package's `requirements` object, snapshotted onto the policy; `mobile` and `email` are required on every call. Validation is deliberately looser than the provider's, so passing it does not guarantee issuance. Applying to a policy that is already `ISSUED`, `ACTIVE`, or `EXPIRED` returns `409`; issuance is not idempotent, so do not blindly retry on `409`; if the policy is being issued, poll `GET /api/insurance/policy`. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [ApplyInsuranceRequest] applyInsuranceRequest (required):
  Future<Response> applyInsuranceWithHttpInfo(ApplyInsuranceRequest applyInsuranceRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/apply';

    // ignore: prefer_final_locals
    Object? postBody = applyInsuranceRequest;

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

  /// Apply insurance
  ///
  /// Issues a reserved policy against a named traveller. `dateOfBirth`, `idNumber`, `passportNumber` and (via `phoneNumber`) `mobile` are governed by the package's `requirements` object, snapshotted onto the policy; `mobile` and `email` are required on every call. Validation is deliberately looser than the provider's, so passing it does not guarantee issuance. Applying to a policy that is already `ISSUED`, `ACTIVE`, or `EXPIRED` returns `409`; issuance is not idempotent, so do not blindly retry on `409`; if the policy is being issued, poll `GET /api/insurance/policy`. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Parameters:
  ///
  /// * [ApplyInsuranceRequest] applyInsuranceRequest (required):
  Future<InsurancePolicyResponse?> applyInsurance(ApplyInsuranceRequest applyInsuranceRequest,) async {
    final response = await applyInsuranceWithHttpInfo(applyInsuranceRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsurancePolicyResponse',) as InsurancePolicyResponse;
    
    }
    return null;
  }

  /// Create insurance order
  ///
  /// Reserves one policy per unit of quantity and debits your partner balance. It does not issue anything: issue each reserved policy (`policyId`) against a named traveller with `POST /api/insurance/apply`. Every `packageId` must start with `insurance-`. The total quantity across all items in a single order cannot exceed 5. `referenceId` must be unique across your orders; reusing one returns `409`. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateInsuranceOrderRequest] createInsuranceOrderRequest (required):
  Future<Response> createInsuranceOrderWithHttpInfo(CreateInsuranceOrderRequest createInsuranceOrderRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/order';

    // ignore: prefer_final_locals
    Object? postBody = createInsuranceOrderRequest;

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

  /// Create insurance order
  ///
  /// Reserves one policy per unit of quantity and debits your partner balance. It does not issue anything: issue each reserved policy (`policyId`) against a named traveller with `POST /api/insurance/apply`. Every `packageId` must start with `insurance-`. The total quantity across all items in a single order cannot exceed 5. `referenceId` must be unique across your orders; reusing one returns `409`. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Parameters:
  ///
  /// * [CreateInsuranceOrderRequest] createInsuranceOrderRequest (required):
  Future<InsuranceOrderResponse?> createInsuranceOrder(CreateInsuranceOrderRequest createInsuranceOrderRequest,) async {
    final response = await createInsuranceOrderWithHttpInfo(createInsuranceOrderRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsuranceOrderResponse',) as InsuranceOrderResponse;
    
    }
    return null;
  }

  /// Get insurance countries
  ///
  /// Returns the countries covered by the insurance catalog. Only countries that have at least one activated insurance product are returned, deduplicated by `code` and sorted alphabetically by `name`. Use `name` as `country` and `code` as `countryCode` on `/api/insurance/packages`. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] geography:
  ///   Filter countries by geography scope. Matching is case-insensitive.
  Future<Response> getInsuranceCountriesWithHttpInfo({ String? geography, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/countries';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (geography != null) {
      queryParams.addAll(_queryParams('', 'geography', geography));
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

  /// Get insurance countries
  ///
  /// Returns the countries covered by the insurance catalog. Only countries that have at least one activated insurance product are returned, deduplicated by `code` and sorted alphabetically by `name`. Use `name` as `country` and `code` as `countryCode` on `/api/insurance/packages`. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Parameters:
  ///
  /// * [String] geography:
  ///   Filter countries by geography scope. Matching is case-insensitive.
  Future<InsuranceCountriesResponse?> getInsuranceCountries({ String? geography, }) async {
    final response = await getInsuranceCountriesWithHttpInfo( geography: geography, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsuranceCountriesResponse',) as InsuranceCountriesResponse;
    
    }
    return null;
  }

  /// Get insurance order
  ///
  /// Returns a specific insurance order. You must provide exactly one of `orderId` or `referenceId`; providing both, or neither, is a validation error. This endpoint only resolves insurance orders; an eSIM order ID returns `404`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] orderId:
  ///   The ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  ///
  /// * [String] referenceId:
  ///   The reference ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  Future<Response> getInsuranceOrderWithHttpInfo({ String? orderId, String? referenceId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/order';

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

  /// Get insurance order
  ///
  /// Returns a specific insurance order. You must provide exactly one of `orderId` or `referenceId`; providing both, or neither, is a validation error. This endpoint only resolves insurance orders; an eSIM order ID returns `404`.
  ///
  /// Parameters:
  ///
  /// * [String] orderId:
  ///   The ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  ///
  /// * [String] referenceId:
  ///   The reference ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`.
  Future<InsuranceOrderResponse?> getInsuranceOrder({ String? orderId, String? referenceId, }) async {
    final response = await getInsuranceOrderWithHttpInfo( orderId: orderId, referenceId: referenceId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsuranceOrderResponse',) as InsuranceOrderResponse;
    
    }
    return null;
  }

  /// Get a single insurance package
  ///
  /// Returns the full product the package belongs to, with its `packages` array narrowed to the single package you requested. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] packageId (required):
  ///   The ID of the insurance package you want to retrieve.
  Future<Response> getInsurancePackageWithHttpInfo(String packageId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/package';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'packageId', packageId));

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

  /// Get a single insurance package
  ///
  /// Returns the full product the package belongs to, with its `packages` array narrowed to the single package you requested. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Parameters:
  ///
  /// * [String] packageId (required):
  ///   The ID of the insurance package you want to retrieve.
  Future<InsurancePackageResponse?> getInsurancePackage(String packageId,) async {
    final response = await getInsurancePackageWithHttpInfo(packageId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsurancePackageResponse',) as InsurancePackageResponse;
    
    }
    return null;
  }

  /// Get insurance packages
  ///
  /// Returns insurance products with their packages. Not paginated; do not send `page` or `pageSize`. Only activated products and packages are returned; a product whose packages are all filtered out is omitted. A `country` or `countryCode` value that does not match exactly yields an empty `packages` array, not an error. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] geography:
  ///   The geography of the insurance packages. Matching is case-insensitive.
  ///
  /// * [String] country:
  ///   Full country name filter. Use the `name` value from `GET /api/insurance/countries`.
  ///
  /// * [String] countryCode:
  ///   ISO country code filter. Use the `code` value from `GET /api/insurance/countries`.
  ///
  /// * [String] packageId:
  ///   The ID of a specific insurance package.
  ///
  /// * [int] day:
  ///   The coverage duration in days. Only packages whose `day` matches exactly are returned.
  Future<Response> getInsurancePackagesWithHttpInfo({ String? geography, String? country, String? countryCode, String? packageId, int? day, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/packages';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (geography != null) {
      queryParams.addAll(_queryParams('', 'geography', geography));
    }
    if (country != null) {
      queryParams.addAll(_queryParams('', 'country', country));
    }
    if (countryCode != null) {
      queryParams.addAll(_queryParams('', 'countryCode', countryCode));
    }
    if (packageId != null) {
      queryParams.addAll(_queryParams('', 'packageId', packageId));
    }
    if (day != null) {
      queryParams.addAll(_queryParams('', 'day', day));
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

  /// Get insurance packages
  ///
  /// Returns insurance products with their packages. Not paginated; do not send `page` or `pageSize`. Only activated products and packages are returned; a product whose packages are all filtered out is omitted. A `country` or `countryCode` value that does not match exactly yields an empty `packages` array, not an error. Eligibility: insurance packages may only be sold to travellers who are citizens or residents of Saudi Arabia.
  ///
  /// Parameters:
  ///
  /// * [String] geography:
  ///   The geography of the insurance packages. Matching is case-insensitive.
  ///
  /// * [String] country:
  ///   Full country name filter. Use the `name` value from `GET /api/insurance/countries`.
  ///
  /// * [String] countryCode:
  ///   ISO country code filter. Use the `code` value from `GET /api/insurance/countries`.
  ///
  /// * [String] packageId:
  ///   The ID of a specific insurance package.
  ///
  /// * [int] day:
  ///   The coverage duration in days. Only packages whose `day` matches exactly are returned.
  Future<InsurancePackagesResponse?> getInsurancePackages({ String? geography, String? country, String? countryCode, String? packageId, int? day, }) async {
    final response = await getInsurancePackagesWithHttpInfo( geography: geography, country: country, countryCode: countryCode, packageId: packageId, day: day, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsurancePackagesResponse',) as InsurancePackagesResponse;
    
    }
    return null;
  }

  /// Get insurance policy
  ///
  /// Returns a specific insurance policy. Use it to read the `requirements` for a policy you already hold, and to poll for the issued policy document after a `409` telling you issuance is in progress. A policy belonging to another partner is reported as `404`, not `403`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] policyId (required):
  ///   The ID of the insurance policy you want to retrieve.
  Future<Response> getInsurancePolicyWithHttpInfo(String policyId,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/policy';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'policyId', policyId));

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

  /// Get insurance policy
  ///
  /// Returns a specific insurance policy. Use it to read the `requirements` for a policy you already hold, and to poll for the issued policy document after a `409` telling you issuance is in progress. A policy belonging to another partner is reported as `404`, not `403`.
  ///
  /// Parameters:
  ///
  /// * [String] policyId (required):
  ///   The ID of the insurance policy you want to retrieve.
  Future<InsurancePolicyResponse?> getInsurancePolicy(String policyId,) async {
    final response = await getInsurancePolicyWithHttpInfo(policyId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsurancePolicyResponse',) as InsurancePolicyResponse;
    
    }
    return null;
  }

  /// Get insurance orders
  ///
  /// Returns insurance orders, newest first (sorted by `createdAt` descending). Only orders you placed through the API are included.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   The status of the insurance orders to return. Matching is exact and case-sensitive.
  ///
  /// * [int] limit:
  ///   The number of insurance orders to return.
  Future<Response> listInsuranceOrdersWithHttpInfo({ String? status, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/orders';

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

  /// Get insurance orders
  ///
  /// Returns insurance orders, newest first (sorted by `createdAt` descending). Only orders you placed through the API are included.
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   The status of the insurance orders to return. Matching is exact and case-sensitive.
  ///
  /// * [int] limit:
  ///   The number of insurance orders to return.
  Future<InsuranceOrdersResponse?> listInsuranceOrders({ String? status, int? limit, }) async {
    final response = await listInsuranceOrdersWithHttpInfo( status: status, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsuranceOrdersResponse',) as InsuranceOrdersResponse;
    
    }
    return null;
  }

  /// Get insurance policies
  ///
  /// Returns insurance policies, newest first (sorted by `createdAt` descending).
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] orderId:
  ///   Return only the policies reserved through this order.
  ///
  /// * [String] status:
  ///   Only policies with this status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`.
  ///
  /// * [int] limit:
  ///   The number of policies to return.
  Future<Response> listInsurancePoliciesWithHttpInfo({ String? orderId, String? status, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/insurance/policies';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (orderId != null) {
      queryParams.addAll(_queryParams('', 'orderId', orderId));
    }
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

  /// Get insurance policies
  ///
  /// Returns insurance policies, newest first (sorted by `createdAt` descending).
  ///
  /// Parameters:
  ///
  /// * [String] orderId:
  ///   Return only the policies reserved through this order.
  ///
  /// * [String] status:
  ///   Only policies with this status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`.
  ///
  /// * [int] limit:
  ///   The number of policies to return.
  Future<InsurancePoliciesResponse?> listInsurancePolicies({ String? orderId, String? status, int? limit, }) async {
    final response = await listInsurancePoliciesWithHttpInfo( orderId: orderId, status: status, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'InsurancePoliciesResponse',) as InsurancePoliciesResponse;
    
    }
    return null;
  }
}
