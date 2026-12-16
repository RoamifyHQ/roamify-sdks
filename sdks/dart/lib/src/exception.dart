// Hand-written (listed in .openapi-generator-ignore).

/// Thrown for every non-2xx answer, and for network errors and timeouts (then [status] is null and [cause]
/// holds the original error).
///
/// The exception actually thrown is a subclass chosen by status (for example [NotFoundException] or
/// [RateLimitException]), so one case can be caught without reading [status]. A status with no named subclass
/// throws [RoamifyException] itself.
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
  String toString() => _describe('RoamifyException', this);
}

String _describe(String name, RoamifyException e) {
  final parts = <String>[
    if (e.status != null) 'status ${e.status}',
    if (e.code != null) 'code ${e.code}',
  ];
  return '$name: ${e.message}${parts.isEmpty ? '' : ' (${parts.join(', ')})'}';
}

/// The API answered `400` (for example a validation error, or an instant order that needs a travel date).
class BadRequestException extends RoamifyException {
  /// Creates an exception.
  BadRequestException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('BadRequestException', this);
}

/// The access token was rejected: a `401`, or a `404` whose `code` is `API_KEY_NOT_FOUND` or whose message says
/// "API key not found" (the API's answer to an unknown token).
class AuthenticationException extends RoamifyException {
  /// Creates an exception.
  AuthenticationException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('AuthenticationException', this);
}

/// The API answered `403`.
class PermissionDeniedException extends RoamifyException {
  /// Creates an exception.
  PermissionDeniedException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('PermissionDeniedException', this);
}

/// The API answered `404` (other than "API key not found", which is an [AuthenticationException]).
class NotFoundException extends RoamifyException {
  /// Creates an exception.
  NotFoundException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('NotFoundException', this);
}

/// The API answered `409` (for example a repeated `referenceId`).
class ConflictException extends RoamifyException {
  /// Creates an exception.
  ConflictException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('ConflictException', this);
}

/// The API answered `422` (for example `REFUND_NOT_ELIGIBLE`).
class UnprocessableEntityException extends RoamifyException {
  /// Creates an exception.
  UnprocessableEntityException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('UnprocessableEntityException', this);
}

/// The API answered `429`: too many requests. [headers] may hold `retry-after`.
class RateLimitException extends RoamifyException {
  /// Creates an exception.
  RateLimitException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('RateLimitException', this);
}

/// The API answered `500` or above.
class InternalServerException extends RoamifyException {
  /// Creates an exception.
  InternalServerException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('InternalServerException', this);
}

/// No answer arrived (a network error): [status] is null and [cause] holds the original error.
class ApiConnectionException extends RoamifyException {
  /// Creates an exception.
  ApiConnectionException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('ApiConnectionException', this);
}

/// The request timed out (the client's or the call's `timeout`); [cause] holds the `TimeoutException`.
class ApiTimeoutException extends ApiConnectionException {
  /// Creates an exception.
  ApiTimeoutException(super.message, {super.status, super.code, super.body, super.headers, super.cause});

  @override
  String toString() => _describe('ApiTimeoutException', this);
}

/// Creates the exception for an answer, a network error or a timeout, picking the named subclass by [status]:
/// null/0 is a network error ([ApiTimeoutException] when [timedOut], else [ApiConnectionException]); a status with
/// no named subclass gives [RoamifyException] itself.
///
/// Internal: not exported from `package:roamify/roamify.dart`.
RoamifyException roamifyExceptionFor(
  String message, {
  int? status,
  String? code,
  Object? body,
  Map<String, String>? headers,
  Object? cause,
  bool timedOut = false,
}) {
  if (status == null || status == 0) {
    return timedOut
        ? ApiTimeoutException(message, status: status, code: code, body: body, headers: headers, cause: cause)
        : ApiConnectionException(message, status: status, code: code, body: body, headers: headers, cause: cause);
  }
  switch (status) {
    case 400:
      return BadRequestException(message, status: status, code: code, body: body, headers: headers, cause: cause);
    case 401:
      return AuthenticationException(message, status: status, code: code, body: body, headers: headers, cause: cause);
    case 403:
      return PermissionDeniedException(message, status: status, code: code, body: body, headers: headers, cause: cause);
    case 404:
      return _isApiKeyNotFound(message, code)
          ? AuthenticationException(message, status: status, code: code, body: body, headers: headers, cause: cause)
          : NotFoundException(message, status: status, code: code, body: body, headers: headers, cause: cause);
    case 409:
      return ConflictException(message, status: status, code: code, body: body, headers: headers, cause: cause);
    case 422:
      return UnprocessableEntityException(message,
          status: status, code: code, body: body, headers: headers, cause: cause);
    case 429:
      return RateLimitException(message, status: status, code: code, body: body, headers: headers, cause: cause);
  }
  if (status >= 500) {
    return InternalServerException(message, status: status, code: code, body: body, headers: headers, cause: cause);
  }
  return RoamifyException(message, status: status, code: code, body: body, headers: headers, cause: cause);
}

/// An unknown access token answers 404 "API key not found": that is an authentication failure.
bool _isApiKeyNotFound(String message, String? code) =>
    code == 'API_KEY_NOT_FOUND' || message.toLowerCase().contains('api key not found');
