// Hand-written (listed in .openapi-generator-ignore).
import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import 'exception.dart';

/// The SDK version, also sent in the User-Agent.
const String roamifyVersion = '0.1.0';

/// The transport shared by every resource: auth, User-Agent, timeouts, errors and opt-in retries.
///
/// Not part of the public API; exposed under `lib/src/` for tests.
class RoamifyHttp {
  /// Creates the transport. [client] is not closed by [close] when given.
  RoamifyHttp({
    required String apiKey,
    required this.baseUrl,
    required this.maxRetries,
    required this.timeout,
    http.Client? client,
  })  : _apiKey = apiKey,
        _client = client ?? http.Client(),
        _ownsClient = client == null;

  /// The value of the User-Agent header.
  static const String userAgent = 'roamify-dart/$roamifyVersion';

  static const Duration _baseDelay = Duration(milliseconds: 500);
  static const Duration _maxDelay = Duration(seconds: 30);

  final String _apiKey;
  final http.Client _client;
  final bool _ownsClient;

  /// Base URL without a trailing slash.
  final String baseUrl;

  /// Retries after a failed attempt (see the README).
  final int maxRetries;

  /// Default per-request timeout.
  final Duration timeout;

  /// Waits between attempts. Replaced in tests.
  Future<void> Function(Duration delay) sleep = (delay) => Future<void>.delayed(delay);

  /// Random source for the backoff jitter, in [0, 1). Replaced in tests.
  double Function() jitter = Random().nextDouble;

  /// Encodes one path parameter.
  static String pathSegment(String value, String name) {
    if (value.isEmpty) throw ArgumentError.value(value, name, 'must not be empty');
    return Uri.encodeComponent(value);
  }

  /// Encodes query parameters in order, skipping nulls.
  static String encodeQuery(Map<String, Object?> query) => query.entries
      .where((e) => e.value != null)
      .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(_queryValue(e.value!))}')
      .join('&');

  static String _queryValue(Object value) {
    if (value is DateTime) return value.toUtc().toIso8601String();
    return value.toString();
  }

  /// Sends a request and decodes the answer with [decode] (a generated model's `fromJson`).
  Future<T> request<T>(
    String method,
    String path, {
    Map<String, Object?>? query,
    Object? body,
    Duration? timeout,
    required T? Function(dynamic json) decode,
  }) async {
    final queryString = query == null ? '' : encodeQuery(query);
    final uri = Uri.parse('$baseUrl$path${queryString.isEmpty ? '' : '?$queryString'}');
    final payload = body == null ? null : encodeBody(body);
    final limit = timeout ?? this.timeout;
    final isGet = method == 'GET';

    for (var attempt = 0;; attempt++) {
      final canRetry = attempt < maxRetries;
      final http.Response response;
      try {
        final request = http.Request(method, uri)
          ..headers['Authorization'] = 'Bearer $_apiKey'
          ..headers['User-Agent'] = userAgent
          ..headers['Accept'] = 'application/json';
        if (payload != null) {
          request.headers['Content-Type'] = 'application/json; charset=utf-8';
          request.bodyBytes = utf8.encode(payload);
        }
        response = await _client.send(request).then(http.Response.fromStream).timeout(limit);
      } on Exception catch (error) {
        // Only GETs are repeated after a network error: a POST/PUT may have reached the API.
        if (isGet && canRetry) {
          await sleep(backoff(attempt));
          continue;
        }
        final timedOut = error is TimeoutException;
        throw roamifyExceptionFor(
          timedOut
              ? 'Request to $method $path timed out after ${limit.inMilliseconds / 1000} s.'
              : 'Request to $method $path failed: $error',
          cause: error,
          timedOut: timedOut,
        );
      }

      final status = response.statusCode;
      if (status >= 200 && status < 300) {
        return _decode(response, decode, method, path);
      }

      final retryable = status == 429 || (isGet && (status == 500 || status == 502 || status == 503 || status == 504));
      if (retryable && canRetry) {
        await sleep(retryAfter(response.headers['retry-after']) ?? backoff(attempt));
        continue;
      }
      throw errorFromResponse(response);
    }
  }

  /// JSON text of a request body: a `Map`/`List` as given, or a generated model through its `toJson()` with
  /// unset (null) fields left out, because the API's validation rejects `null` for optional fields.
  static String encodeBody(Object body) {
    if (body is Map || body is List) return jsonEncode(body);
    try {
      return jsonEncode(_withoutNulls(jsonDecode(jsonEncode(body))));
    } on JsonUnsupportedObjectError {
      throw ArgumentError.value(body, 'body', 'must be a generated model, a Map or a List');
    }
  }

  static Object? _withoutNulls(Object? value) {
    if (value is Map) {
      return {
        for (final entry in value.entries)
          if (entry.value != null) entry.key: _withoutNulls(entry.value),
      };
    }
    if (value is List) return value.map(_withoutNulls).toList();
    return value;
  }

  T _decode<T>(http.Response response, T? Function(dynamic) decode, String method, String path) {
    final text = _text(response);
    try {
      final value = decode(text.trim().isEmpty ? <String, dynamic>{} : jsonDecode(text));
      if (value == null) throw const FormatException('the answer is not a JSON object');
      return value;
    } on Object catch (error) {
      if (error is! FormatException && error is! TypeError && error is! ArgumentError) rethrow;
      throw roamifyExceptionFor(
        'Could not decode the answer to $method $path: $error',
        status: response.statusCode,
        body: _parseBody(text),
        headers: response.headers,
        cause: error,
      );
    }
  }

  /// Builds the [RoamifyException] (the named subclass for its status) of a non-2xx answer.
  static RoamifyException errorFromResponse(http.Response response) {
    final body = _parseBody(_text(response));
    String? message;
    String? code;
    if (body is Map) {
      message = _string(body['message']) ?? _string(body['error']);
      code = _string(body['code']);
    }
    if (message == null || message.isEmpty) {
      final reason = response.reasonPhrase;
      message = reason == null || reason.isEmpty ? 'HTTP ${response.statusCode}' : reason;
    }
    return roamifyExceptionFor(message, status: response.statusCode, code: code, body: body, headers: response.headers);
  }

  // The API sends UTF-8 JSON; package:http would fall back to Latin-1 without a charset.
  static String _text(http.Response response) => utf8.decode(response.bodyBytes, allowMalformed: true);

  static String? _string(Object? value) => value is String ? value : null;

  static Object? _parseBody(String text) {
    if (text.trim().isEmpty) return text;
    try {
      return jsonDecode(text);
    } on FormatException {
      return text;
    }
  }

  /// Full-jitter exponential backoff: random in [0, min(30 s, 500 ms * 2^attempt)].
  Duration backoff(int attempt) {
    final ceiling = min(_maxDelay.inMicroseconds, _baseDelay.inMicroseconds * pow(2, min(attempt, 30)));
    return Duration(microseconds: (jitter() * ceiling).round());
  }

  /// The `Retry-After` delay (seconds or HTTP date), capped at 30 s; null when absent or unreadable.
  static Duration? retryAfter(String? header, {DateTime? now}) {
    if (header == null || header.trim().isEmpty) return null;
    final raw = header.trim();
    Duration delay;
    final seconds = num.tryParse(raw);
    if (seconds != null) {
      delay = Duration(microseconds: (max(0, seconds) * 1000000).round());
    } else {
      final date = _parseHttpDate(raw);
      if (date == null) return null;
      delay = date.difference((now ?? DateTime.now()).toUtc());
      if (delay.isNegative) delay = Duration.zero;
    }
    return delay > _maxDelay ? _maxDelay : delay;
  }

  static const _months = ['jan', 'feb', 'mar', 'apr', 'may', 'jun', 'jul', 'aug', 'sep', 'oct', 'nov', 'dec'];

  /// Parses an IMF-fixdate (`Sun, 06 Nov 1994 08:49:37 GMT`), the HTTP date format of `Retry-After`.
  static DateTime? _parseHttpDate(String value) {
    final match =
        RegExp(r'^[A-Za-z]{3}, (\d{1,2}) ([A-Za-z]{3}) (\d{4}) (\d{2}):(\d{2}):(\d{2}) GMT$').firstMatch(value);
    if (match == null) return null;
    final month = _months.indexOf(match.group(2)!.toLowerCase());
    if (month < 0) return null;
    return DateTime.utc(
      int.parse(match.group(3)!),
      month + 1,
      int.parse(match.group(1)!),
      int.parse(match.group(4)!),
      int.parse(match.group(5)!),
      int.parse(match.group(6)!),
    );
  }

  /// Closes the HTTP client the transport created (one passed in is left open).
  void close() {
    if (_ownsClient) _client.close();
  }
}
