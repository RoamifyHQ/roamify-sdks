//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class ESIMsApi {
  ESIMsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Generate eSIM profile
  ///
  /// Generates an eSIM profile for an `esimId` from your order. If you created the order with a `referenceId`, you can use it to generate profiles for all eSIMs in the order; the response is then an array of eSIMs. Profile generation can take up to 90 seconds; set your request timeout to at least 90 seconds. If the request times out or fails with \"eSIM is still pending processing\", retrieve the eSIM with `GET /api/esim?esimId=...`. Note: \"eSIM is still pending processing\", a missing or malformed `startDate`, and a `startDate` less than two days out currently answer `500`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [ApplyEsimProfileRequest] applyEsimProfileRequest (required):
  Future<Response> applyEsimProfileWithHttpInfo(ApplyEsimProfileRequest applyEsimProfileRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/apply';

    // ignore: prefer_final_locals
    Object? postBody = applyEsimProfileRequest;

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

  /// Generate eSIM profile
  ///
  /// Generates an eSIM profile for an `esimId` from your order. If you created the order with a `referenceId`, you can use it to generate profiles for all eSIMs in the order; the response is then an array of eSIMs. Profile generation can take up to 90 seconds; set your request timeout to at least 90 seconds. If the request times out or fails with \"eSIM is still pending processing\", retrieve the eSIM with `GET /api/esim?esimId=...`. Note: \"eSIM is still pending processing\", a missing or malformed `startDate`, and a `startDate` less than two days out currently answer `500`.
  ///
  /// Parameters:
  ///
  /// * [ApplyEsimProfileRequest] applyEsimProfileRequest (required):
  Future<ApplyEsimProfileResponse?> applyEsimProfile(ApplyEsimProfileRequest applyEsimProfileRequest,) async {
    final response = await applyEsimProfileWithHttpInfo(applyEsimProfileRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApplyEsimProfileResponse',) as ApplyEsimProfileResponse;
    
    }
    return null;
  }

  /// Generate eSIMs Link
  ///
  /// After you have created an eSIM profile, generates a link to share with your customers. The link allows them to install the eSIM profile on their devices, protected by an access code. Provide `iccid` or `esimId`; `esimId` is not needed if you included the `iccid`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateEsimLinkRequest] createEsimLinkRequest (required):
  Future<Response> createEsimLinkWithHttpInfo(CreateEsimLinkRequest createEsimLinkRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/link';

    // ignore: prefer_final_locals
    Object? postBody = createEsimLinkRequest;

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

  /// Generate eSIMs Link
  ///
  /// After you have created an eSIM profile, generates a link to share with your customers. The link allows them to install the eSIM profile on their devices, protected by an access code. Provide `iccid` or `esimId`; `esimId` is not needed if you included the `iccid`.
  ///
  /// Parameters:
  ///
  /// * [CreateEsimLinkRequest] createEsimLinkRequest (required):
  Future<EsimLinkResponse?> createEsimLink(CreateEsimLinkRequest createEsimLinkRequest,) async {
    final response = await createEsimLinkWithHttpInfo(createEsimLinkRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimLinkResponse',) as EsimLinkResponse;
    
    }
    return null;
  }

  /// Get eSIM compatible top-ups
  ///
  /// Returns the top-up packages compatible with an eSIM. Use a returned `packageId` with `POST /api/esim/order/topup`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  ///
  /// * [int] days:
  ///   The number of days for which the eSIM package is valid.
  ///
  /// * [num] gbs:
  ///   The amount of data in GB for which the eSIM package is valid.
  ///
  /// * [bool] isUnlimited:
  ///   The flag to indicate if the eSIM package is unlimited.
  ///
  /// * [String] packageId:
  ///   The ID of the eSIM package.
  Future<Response> getCompatibleTopUpPackagesWithHttpInfo(String iccid, { int? days, num? gbs, bool? isUnlimited, String? packageId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/topup/packages';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'iccid', iccid));
    if (days != null) {
      queryParams.addAll(_queryParams('', 'days', days));
    }
    if (gbs != null) {
      queryParams.addAll(_queryParams('', 'gbs', gbs));
    }
    if (isUnlimited != null) {
      queryParams.addAll(_queryParams('', 'isUnlimited', isUnlimited));
    }
    if (packageId != null) {
      queryParams.addAll(_queryParams('', 'packageId', packageId));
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

  /// Get eSIM compatible top-ups
  ///
  /// Returns the top-up packages compatible with an eSIM. Use a returned `packageId` with `POST /api/esim/order/topup`.
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  ///
  /// * [int] days:
  ///   The number of days for which the eSIM package is valid.
  ///
  /// * [num] gbs:
  ///   The amount of data in GB for which the eSIM package is valid.
  ///
  /// * [bool] isUnlimited:
  ///   The flag to indicate if the eSIM package is unlimited.
  ///
  /// * [String] packageId:
  ///   The ID of the eSIM package.
  Future<TopUpPackagesResponse?> getCompatibleTopUpPackages(String iccid, { int? days, num? gbs, bool? isUnlimited, String? packageId, }) async {
    final response = await getCompatibleTopUpPackagesWithHttpInfo(iccid,  days: days, gbs: gbs, isUnlimited: isUnlimited, packageId: packageId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'TopUpPackagesResponse',) as TopUpPackagesResponse;
    
    }
    return null;
  }

  /// Get eSIM by ICCID or eSIM ID
  ///
  /// Returns an eSIM. The endpoint requires either `iccid` or `esimId`, but not both. Use `esimId` to retrieve the eSIM when a generate eSIM profile request failed due to server load.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] iccid:
  ///   The ICCID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`.
  ///
  /// * [String] esimId:
  ///   The ID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`.
  Future<Response> getEsimWithHttpInfo({ String? iccid, String? esimId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (iccid != null) {
      queryParams.addAll(_queryParams('', 'iccid', iccid));
    }
    if (esimId != null) {
      queryParams.addAll(_queryParams('', 'esimId', esimId));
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

  /// Get eSIM by ICCID or eSIM ID
  ///
  /// Returns an eSIM. The endpoint requires either `iccid` or `esimId`, but not both. Use `esimId` to retrieve the eSIM when a generate eSIM profile request failed due to server load.
  ///
  /// Parameters:
  ///
  /// * [String] iccid:
  ///   The ICCID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`.
  ///
  /// * [String] esimId:
  ///   The ID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`.
  Future<EsimResponse?> getEsim({ String? iccid, String? esimId, }) async {
    final response = await getEsimWithHttpInfo( iccid: iccid, esimId: esimId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimResponse',) as EsimResponse;
    
    }
    return null;
  }

  /// Get eSIM events
  ///
  /// Returns the end-to-end lifecycle events of an eSIM, when applicable, to help you and your support team understand its history. At least one of `iccid`, `esimId`, or `referenceId` is required.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] iccid:
  ///   The ICCID of the eSIM. At least one of `iccid`, `esimId`, or `referenceId` is required. Send exactly one of `iccid`, `esimId` and `referenceId`.
  ///
  /// * [String] esimId:
  ///   The esimId provided by Roamify. Send exactly one of `iccid`, `esimId` and `referenceId`.
  ///
  /// * [String] referenceId:
  ///   The referenceId provided by you when creating the order. Send exactly one of `iccid`, `esimId` and `referenceId`.
  Future<Response> getEsimEventsWithHttpInfo({ String? iccid, String? esimId, String? referenceId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/events';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (iccid != null) {
      queryParams.addAll(_queryParams('', 'iccid', iccid));
    }
    if (esimId != null) {
      queryParams.addAll(_queryParams('', 'esimId', esimId));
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

  /// Get eSIM events
  ///
  /// Returns the end-to-end lifecycle events of an eSIM, when applicable, to help you and your support team understand its history. At least one of `iccid`, `esimId`, or `referenceId` is required.
  ///
  /// Parameters:
  ///
  /// * [String] iccid:
  ///   The ICCID of the eSIM. At least one of `iccid`, `esimId`, or `referenceId` is required. Send exactly one of `iccid`, `esimId` and `referenceId`.
  ///
  /// * [String] esimId:
  ///   The esimId provided by Roamify. Send exactly one of `iccid`, `esimId` and `referenceId`.
  ///
  /// * [String] referenceId:
  ///   The referenceId provided by you when creating the order. Send exactly one of `iccid`, `esimId` and `referenceId`.
  Future<EsimEvents?> getEsimEvents({ String? iccid, String? esimId, String? referenceId, }) async {
    final response = await getEsimEventsWithHttpInfo( iccid: iccid, esimId: esimId, referenceId: referenceId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimEvents',) as EsimEvents;
    
    }
    return null;
  }

  /// Get eSIM packages history
  ///
  /// Returns the history of eSIM packages applied to an eSIM.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  Future<Response> getEsimPackagesHistoryWithHttpInfo(String iccid,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/history';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'iccid', iccid));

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

  /// Get eSIM packages history
  ///
  /// Returns the history of eSIM packages applied to an eSIM.
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  Future<EsimPackagesHistoryResponse?> getEsimPackagesHistory(String iccid,) async {
    final response = await getEsimPackagesHistoryWithHttpInfo(iccid,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimPackagesHistoryResponse',) as EsimPackagesHistoryResponse;
    
    }
    return null;
  }

  /// Get eSIM usage
  ///
  /// Returns the usage of an eSIM. If the eSIM's `withUsageCheck` is `false`, usage check is not supported; find instructions in the `notes` property. If usage cannot be read the API answers `500` \"Usage not available or found\".
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  Future<Response> getEsimUsageWithHttpInfo(String iccid,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/usage';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'iccid', iccid));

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

  /// Get eSIM usage
  ///
  /// Returns the usage of an eSIM. If the eSIM's `withUsageCheck` is `false`, usage check is not supported; find instructions in the `notes` property. If usage cannot be read the API answers `500` \"Usage not available or found\".
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  Future<EsimUsageResponse?> getEsimUsage(String iccid,) async {
    final response = await getEsimUsageWithHttpInfo(iccid,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimUsageResponse',) as EsimUsageResponse;
    
    }
    return null;
  }

  /// Get eSIM usage details
  ///
  /// Returns the usage of an eSIM with data usage records. If the eSIM's `withUsageCheck` is `false`, usage check is not supported; find instructions in the `notes` property.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  Future<Response> getEsimUsageDetailsWithHttpInfo(String iccid,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/usage/details';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'iccid', iccid));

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

  /// Get eSIM usage details
  ///
  /// Returns the usage of an eSIM with data usage records. If the eSIM's `withUsageCheck` is `false`, usage check is not supported; find instructions in the `notes` property.
  ///
  /// Parameters:
  ///
  /// * [String] iccid (required):
  ///   The ICCID of the eSIM.
  Future<EsimUsageDetailsResponse?> getEsimUsageDetails(String iccid,) async {
    final response = await getEsimUsageDetailsWithHttpInfo(iccid,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimUsageDetailsResponse',) as EsimUsageDetailsResponse;
    
    }
    return null;
  }

  /// Get eSIMs list
  ///
  /// Returns a list of eSIMs. There are no required parameters for this endpoint.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   Filter by status: `NEW` (not yet processed), `READY` (ready to be downloaded), `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`.
  ///
  /// * [int] limit:
  ///   The number of eSIMs to return.
  ///
  /// * [String] referenceId:
  ///   Only the eSIMs of the order created with this `referenceId`. `status` and `limit` are then ignored, `data` becomes `{\"esims\": [...]}`, and an unknown `referenceId` answers `404`.
  Future<Response> listEsimsWithHttpInfo({ String? status, int? limit, String? referenceId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esims';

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

  /// Get eSIMs list
  ///
  /// Returns a list of eSIMs. There are no required parameters for this endpoint.
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   Filter by status: `NEW` (not yet processed), `READY` (ready to be downloaded), `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`.
  ///
  /// * [int] limit:
  ///   The number of eSIMs to return.
  ///
  /// * [String] referenceId:
  ///   Only the eSIMs of the order created with this `referenceId`. `status` and `limit` are then ignored, `data` becomes `{\"esims\": [...]}`, and an unknown `referenceId` answers `404`.
  Future<EsimsResponse?> listEsims({ String? status, int? limit, String? referenceId, }) async {
    final response = await listEsimsWithHttpInfo( status: status, limit: limit, referenceId: referenceId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimsResponse',) as EsimsResponse;
    
    }
    return null;
  }

  /// Send SMS
  ///
  /// Sends an SMS message to an eSIM. Both `iccid` and `message` are required in the request body.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [SendEsimSmsRequest] sendEsimSmsRequest (required):
  Future<Response> sendEsimSmsWithHttpInfo(SendEsimSmsRequest sendEsimSmsRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/sms';

    // ignore: prefer_final_locals
    Object? postBody = sendEsimSmsRequest;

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

  /// Send SMS
  ///
  /// Sends an SMS message to an eSIM. Both `iccid` and `message` are required in the request body.
  ///
  /// Parameters:
  ///
  /// * [SendEsimSmsRequest] sendEsimSmsRequest (required):
  Future<SendEsimSmsResponse?> sendEsimSms(SendEsimSmsRequest sendEsimSmsRequest,) async {
    final response = await sendEsimSmsWithHttpInfo(sendEsimSmsRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SendEsimSmsResponse',) as SendEsimSmsResponse;
    
    }
    return null;
  }
}
