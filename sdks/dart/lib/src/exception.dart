// Hand-written (listed in .openapi-generator-ignore).

/// Thrown for every non-2xx answer, and for network errors and timeouts (then [status] is null and [cause]
/// holds the original error).
class RoamifyException implements Exception {
  /// Creates an exception.
  RoamifyException(
    this.message, {
    this.status,
    this.code,
    this.body,
    Map<String, String>? headers,
    this.cause,
  }) : headers = headers ?? const {};

  /// The HTTP status, or null for a network error or a timeout.
  final int? status;

  /// The body's `message`, else its `error`, else the HTTP reason.
  final String message;

  /// The API's `code` (refund endpoints, e.g. `REFUND_NOT_ELIGIBLE`), or null.
  final String? code;

  /// The parsed JSON body (a `Map` or `List`; for example with `recovery` on the instant order's 400), else the
  /// raw text; null for a network error.
  final Object? body;

  /// The response headers, with lowercase names. Empty for a network error.
  final Map<String, String> headers;

  /// The original error of a network failure or a timeout.
  final Object? cause;

  @override
  String toString() {
    final parts = <String>[
      if (status != null) 'status $status',
      if (code != null) 'code $code',
    ];
    return 'RoamifyException: $message${parts.isEmpty ? '' : ' (${parts.join(', ')})'}';
  }
}
