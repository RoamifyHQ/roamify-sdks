// Hand-written (listed in .openapi-generator-ignore).
import 'dart:io' show Platform;

import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

import 'environment.dart';
import 'http.dart';
import 'resources.dart';

/// Client of the Roamify partner API. One instance per access token; reuse it, and [close] it when done.
///
/// ```dart
/// final roamify = Roamify(Platform.environment['ROAMIFY_API_KEY']);
/// final packages = await roamify.esims.listPackages(countryCode: 'JP');
/// ```
class Roamify {
  /// Creates a client.
  ///
  /// - [apiKey]: the Partner Portal access token; when null or empty, the `ROAMIFY_API_KEY` environment variable.
  ///   Throws [ArgumentError] when neither is set.
  /// - [environment]: [RoamifyEnvironment.production] (default) or [RoamifyEnvironment.development].
  /// - [baseUrl]: overrides the environment's URL (a proxy or a mock server).
  /// - [maxRetries]: retries after a failed attempt; default 0. See the README for what is retried.
  /// - [timeout]: per-request timeout; default 60 seconds.
  /// - [httpClient]: the `package:http` client to send requests with (for tests and proxies); not closed by [close].
  factory Roamify(
    String? apiKey, {
    RoamifyEnvironment environment = RoamifyEnvironment.production,
    String? baseUrl,
    int maxRetries = 0,
    Duration timeout = const Duration(seconds: 60),
    http.Client? httpClient,
  }) {
    var key = apiKey?.trim() ?? '';
    if (key.isEmpty) key = (environmentOverride ?? _platformEnvironment)()[apiKeyEnvironmentVariable]?.trim() ?? '';
    if (key.isEmpty) {
      throw ArgumentError('Missing Roamify API key: pass it to Roamify(...) or set the ROAMIFY_API_KEY environment '
          'variable (the access token from the Partner Portal).');
    }

    var url = (baseUrl == null || baseUrl.trim().isEmpty) ? environment.baseUrl : baseUrl.trim();
    final parsed = Uri.tryParse(url);
    if (parsed == null || !parsed.isAbsolute || !(parsed.scheme == 'http' || parsed.scheme == 'https')) {
      throw ArgumentError.value(baseUrl, 'baseUrl', 'must be an absolute http(s) URL');
    }
    while (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }
    if (maxRetries < 0) throw ArgumentError.value(maxRetries, 'maxRetries', 'must be 0 or more');
    if (timeout <= Duration.zero) throw ArgumentError.value(timeout, 'timeout', 'must be positive');

    return Roamify._(
      environment,
      RoamifyHttp(apiKey: key, baseUrl: url, maxRetries: maxRetries, timeout: timeout, client: httpClient),
    );
  }

  Roamify._(this.environment, this._http)
      : health = HealthResource(_http),
        esims = EsimsResource(_http),
        orders = OrdersResource(_http),
        balance = BalanceResource(_http),
        vouchers = VouchersResource(_http),
        refunds = RefundsResource(_http),
        insurance = InsuranceResource(_http),
        exchangeRates = ExchangeRatesResource(_http),
        affiliate = AffiliateResource(_http);

  /// The SDK version, also sent in the User-Agent.
  static const String version = roamifyVersion;

  /// The environment variable read when no API key is passed.
  static const String apiKeyEnvironmentVariable = 'ROAMIFY_API_KEY';

  /// Replaces the process environment when reading `ROAMIFY_API_KEY` (tests only).
  @visibleForTesting
  static Map<String, String> Function()? environmentOverride;

  static Map<String, String> _platformEnvironment() => Platform.environment;

  final RoamifyHttp _http;

  /// The environment chosen (ignored when `baseUrl` was given).
  final RoamifyEnvironment environment;

  /// The base URL every request goes to, without a trailing slash.
  String get baseUrl => _http.baseUrl;

  /// The transport (tests only).
  @visibleForTesting
  RoamifyHttp get transport => _http;

  /// API health check.
  final HealthResource health;

  /// eSIM catalog, profiles, usage, top-up packages, SMS, links and events.
  final EsimsResource esims;

  /// eSIM orders and top-up orders.
  final OrdersResource orders;

  /// Account balance.
  final BalanceResource balance;

  /// eSIM vouchers.
  final VouchersResource vouchers;

  /// Refund requests.
  final RefundsResource refunds;

  /// Travel insurance catalog, orders and policies.
  final InsuranceResource insurance;

  /// Currencies and exchange rates.
  final ExchangeRatesResource exchangeRates;

  /// Affiliate package catalog.
  final AffiliateResource affiliate;

  /// Closes the HTTP client this instance created (one passed as `httpClient` is left open).
  void close() => _http.close();
}
