//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class AffiliateApi {
  AffiliateApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get affiliate links
  ///
  /// Once onboarded, you are assigned a dedicated endpoint to fetch your affiliate links. Returns all available eSIM packages with a referral link for each package. The referral link includes your unique identifier, which is used to track the sales you make. Customers must click your referral link for the sale to be tracked.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] partnerSlug (required):
  ///   Your dedicated unique name, assigned when you are onboarded.
  ///
  /// * [String] countryCode:
  ///   Only destinations with this country code.
  ///
  /// * [String] country:
  ///   Alias of `countryCode` (affiliates have always sent the code here). Used only when `countryCode` is absent.
  ///
  /// * [String] code:
  ///   Only destinations whose network coverage includes this country code.
  ///
  /// * [String] geography:
  ///   `local`, `regional` or `global`.
  ///
  /// * [int] days:
  ///   Only packages valid for exactly this many days.
  ///
  /// * [num] gbs:
  ///   Only packages with exactly this much data, in GB.
  ///
  /// * [bool] isUnlimited:
  ///   Send `true` to return only unlimited packages.
  ///
  /// * [String] packageId:
  ///   Only the package with this ID.
  Future<Response> getAffiliatePackagesWithHttpInfo(String partnerSlug, { String? countryCode, String? country, String? code, String? geography, int? days, num? gbs, bool? isUnlimited, String? packageId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/esim/{partnerSlug}/packages'
      .replaceAll('{partnerSlug}', partnerSlug);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (countryCode != null) {
      queryParams.addAll(_queryParams('', 'countryCode', countryCode));
    }
    if (country != null) {
      queryParams.addAll(_queryParams('', 'country', country));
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

  /// Get affiliate links
  ///
  /// Once onboarded, you are assigned a dedicated endpoint to fetch your affiliate links. Returns all available eSIM packages with a referral link for each package. The referral link includes your unique identifier, which is used to track the sales you make. Customers must click your referral link for the sale to be tracked.
  ///
  /// Parameters:
  ///
  /// * [String] partnerSlug (required):
  ///   Your dedicated unique name, assigned when you are onboarded.
  ///
  /// * [String] countryCode:
  ///   Only destinations with this country code.
  ///
  /// * [String] country:
  ///   Alias of `countryCode` (affiliates have always sent the code here). Used only when `countryCode` is absent.
  ///
  /// * [String] code:
  ///   Only destinations whose network coverage includes this country code.
  ///
  /// * [String] geography:
  ///   `local`, `regional` or `global`.
  ///
  /// * [int] days:
  ///   Only packages valid for exactly this many days.
  ///
  /// * [num] gbs:
  ///   Only packages with exactly this much data, in GB.
  ///
  /// * [bool] isUnlimited:
  ///   Send `true` to return only unlimited packages.
  ///
  /// * [String] packageId:
  ///   Only the package with this ID.
  Future<AffiliatePackagesResponse?> getAffiliatePackages(String partnerSlug, { String? countryCode, String? country, String? code, String? geography, int? days, num? gbs, bool? isUnlimited, String? packageId, }) async {
    final response = await getAffiliatePackagesWithHttpInfo(partnerSlug,  countryCode: countryCode, country: country, code: code, geography: geography, days: days, gbs: gbs, isUnlimited: isUnlimited, packageId: packageId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AffiliatePackagesResponse',) as AffiliatePackagesResponse;
    
    }
    return null;
  }
}
