//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;


class ExchangeRatesApi {
  ExchangeRatesApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get supported currencies
  ///
  /// Returns all supported currencies. The request does not require any parameters.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> getCurrenciesWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/currencies';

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

  /// Get supported currencies
  ///
  /// Returns all supported currencies. The request does not require any parameters.
  Future<CurrenciesResponse?> getCurrencies() async {
    final response = await getCurrenciesWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CurrenciesResponse',) as CurrenciesResponse;
    
    }
    return null;
  }

  /// Get exchange rates
  ///
  /// Returns exchange rates between a source and a target currency. Without `datetime`, `from`, `to` or `interval`, the latest exchange rate is used. Pass `datetime` to convert at a point in time, or `from`/`to` with `interval` for historical data. If `datetime` is provided, do not provide `from`, `to` or `interval`; if `from` or `to` is provided, also provide `interval` and do not provide `datetime`. Otherwise the API returns an error.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] source_:
  ///   The source currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted.
  ///
  /// * [String] target:
  ///   The target currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted.
  ///
  /// * [String] datetime:
  ///   The date and time for which you want the exchange rate, in ISO 8601 format. If not provided, the latest exchange rate is used. Do not combine with `from`, `to` or `interval`. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  ///
  /// * [String] from:
  ///   The start date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  ///
  /// * [String] to:
  ///   The end date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  ///
  /// * [String] interval:
  ///   The interval for the historical data. Required when `from` or `to` is provided.
  Future<Response> getExchangeRatesWithHttpInfo({ String? source_, String? target, String? datetime, String? from, String? to, String? interval, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/rates';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (source_ != null) {
      queryParams.addAll(_queryParams('', 'source', source_));
    }
    if (target != null) {
      queryParams.addAll(_queryParams('', 'target', target));
    }
    if (datetime != null) {
      queryParams.addAll(_queryParams('', 'datetime', datetime));
    }
    if (from != null) {
      queryParams.addAll(_queryParams('', 'from', from));
    }
    if (to != null) {
      queryParams.addAll(_queryParams('', 'to', to));
    }
    if (interval != null) {
      queryParams.addAll(_queryParams('', 'interval', interval));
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

  /// Get exchange rates
  ///
  /// Returns exchange rates between a source and a target currency. Without `datetime`, `from`, `to` or `interval`, the latest exchange rate is used. Pass `datetime` to convert at a point in time, or `from`/`to` with `interval` for historical data. If `datetime` is provided, do not provide `from`, `to` or `interval`; if `from` or `to` is provided, also provide `interval` and do not provide `datetime`. Otherwise the API returns an error.
  ///
  /// Parameters:
  ///
  /// * [String] source_:
  ///   The source currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted.
  ///
  /// * [String] target:
  ///   The target currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted.
  ///
  /// * [String] datetime:
  ///   The date and time for which you want the exchange rate, in ISO 8601 format. If not provided, the latest exchange rate is used. Do not combine with `from`, `to` or `interval`. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  ///
  /// * [String] from:
  ///   The start date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  ///
  /// * [String] to:
  ///   The end date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds.
  ///
  /// * [String] interval:
  ///   The interval for the historical data. Required when `from` or `to` is provided.
  Future<ExchangeRatesResponse?> getExchangeRates({ String? source_, String? target, String? datetime, String? from, String? to, String? interval, }) async {
    final response = await getExchangeRatesWithHttpInfo( source_: source_, target: target, datetime: datetime, from: from, to: to, interval: interval, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ExchangeRatesResponse',) as ExchangeRatesResponse;
    
    }
    return null;
  }
}
