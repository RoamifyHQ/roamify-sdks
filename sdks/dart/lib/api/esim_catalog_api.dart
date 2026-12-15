//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class ESIMCatalogApi {
  ESIMCatalogApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get eSIM compatible devices
  ///
  /// Returns the list of eSIM compatible devices. There are no required parameters for this endpoint.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> getCompatibleDevicesWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/compatible-devices';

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

  /// Get eSIM compatible devices
  ///
  /// Returns the list of eSIM compatible devices. There are no required parameters for this endpoint.
  Future<CompatibleDevicesResponse?> getCompatibleDevices() async {
    final response = await getCompatibleDevicesWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CompatibleDevicesResponse',) as CompatibleDevicesResponse;
    
    }
    return null;
  }

  /// Get eSIM supported countries
  ///
  /// Returns the list of eSIM supported countries. Use the returned `name` and `code` when querying `/api/esim/packages`: `country` must use `name` and `countryCode` must use `code`. Arbitrary country strings are not accepted.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] geography:
  ///   Filter countries by geography scope.
  Future<Response> getEsimCountriesWithHttpInfo({ String? geography, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/countries';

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

  /// Get eSIM supported countries
  ///
  /// Returns the list of eSIM supported countries. Use the returned `name` and `code` when querying `/api/esim/packages`: `country` must use `name` and `countryCode` must use `code`. Arbitrary country strings are not accepted.
  ///
  /// Parameters:
  ///
  /// * [String] geography:
  ///   Filter countries by geography scope.
  Future<EsimCountriesResponse?> getEsimCountries({ String? geography, }) async {
    final response = await getEsimCountriesWithHttpInfo( geography: geography, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimCountriesResponse',) as EsimCountriesResponse;
    
    }
    return null;
  }

  /// Get eSIM packages
  ///
  /// Returns eSIM packages, paginated. If you do not pass `page` and `pageSize`, you may only receive the first page. To fetch all packages, iterate pages until the current page returns fewer items than your `pageSize`. `country` and `countryCode` have different meanings; both must use values returned from `GET /api/esim/countries`.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   Page number to retrieve, starting at 1.
  ///
  /// * [int] pageSize:
  ///   Destinations per page, from 1 to 250. Default 50.
  ///
  /// * [String] country:
  ///   Full country name filter. Use the `name` value from `GET /api/esim/countries`.
  ///
  /// * [String] countryCode:
  ///   ISO country code filter. Use the `code` value from `GET /api/esim/countries`.
  ///
  /// * [String] code:
  ///   Only destinations whose network coverage (`signals[].code`) includes this country code, for example `FR`, so regional and global destinations that cover it are returned too. Accepted by the API; not in the guide.
  ///
  /// * [String] geography:
  ///   The geography of the eSIM packages: `local`, `regional` or `global` packages.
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
  Future<Response> getEsimPackagesWithHttpInfo({ int? page, int? pageSize, String? country, String? countryCode, String? code, String? geography, int? days, num? gbs, bool? isUnlimited, String? packageId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/packages';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (pageSize != null) {
      queryParams.addAll(_queryParams('', 'pageSize', pageSize));
    }
    if (country != null) {
      queryParams.addAll(_queryParams('', 'country', country));
    }
    if (countryCode != null) {
      queryParams.addAll(_queryParams('', 'countryCode', countryCode));
    }
    if (code != null) {
      queryParams.addAll(_queryParams('', 'code', code));
    }
    if (geography != null) {
      queryParams.addAll(_queryParams('', 'geography', geography));
    }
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

  /// Get eSIM packages
  ///
  /// Returns eSIM packages, paginated. If you do not pass `page` and `pageSize`, you may only receive the first page. To fetch all packages, iterate pages until the current page returns fewer items than your `pageSize`. `country` and `countryCode` have different meanings; both must use values returned from `GET /api/esim/countries`.
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   Page number to retrieve, starting at 1.
  ///
  /// * [int] pageSize:
  ///   Destinations per page, from 1 to 250. Default 50.
  ///
  /// * [String] country:
  ///   Full country name filter. Use the `name` value from `GET /api/esim/countries`.
  ///
  /// * [String] countryCode:
  ///   ISO country code filter. Use the `code` value from `GET /api/esim/countries`.
  ///
  /// * [String] code:
  ///   Only destinations whose network coverage (`signals[].code`) includes this country code, for example `FR`, so regional and global destinations that cover it are returned too. Accepted by the API; not in the guide.
  ///
  /// * [String] geography:
  ///   The geography of the eSIM packages: `local`, `regional` or `global` packages.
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
  Future<EsimPackagesResponse?> getEsimPackages({ int? page, int? pageSize, String? country, String? countryCode, String? code, String? geography, int? days, num? gbs, bool? isUnlimited, String? packageId, }) async {
    final response = await getEsimPackagesWithHttpInfo( page: page, pageSize: pageSize, country: country, countryCode: countryCode, code: code, geography: geography, days: days, gbs: gbs, isUnlimited: isUnlimited, packageId: packageId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'EsimPackagesResponse',) as EsimPackagesResponse;
    
    }
    return null;
  }
}
