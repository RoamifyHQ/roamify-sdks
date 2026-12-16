// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.net.SocketTimeoutException;
import java.net.http.HttpTimeoutException;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeoutException;

/**
 * The one error every Roamify call throws: a non-2xx answer, or a network error ({@link #getStatus()} is {@code null}
 * and {@link #getCause()} is the original error).
 *
 * <p>The error actually thrown is a subclass chosen by status (see {@link #forStatus}), so one case can be caught
 * without reading the status: {@link BadRequestException} (400), {@link AuthenticationException} (401, or a 404 "API
 * key not found"), {@link PermissionDeniedException} (403), {@link NotFoundException} (any other 404),
 * {@link ConflictException} (409), {@link UnprocessableEntityException} (422), {@link RateLimitException} (429),
 * {@link InternalServerException} (500 and above), {@link ApiConnectionException} (no answer) and
 * {@link ApiTimeoutException} (timed out; also an {@link ApiConnectionException}). Any other status throws this class
 * itself.
 */
public class RoamifyException extends RuntimeException {
  private static final long serialVersionUID = 1L;

  private final Integer status;
  private final String errorCode;
  private final transient Object body;
  private final Map<String, List<String>> headers;

  public RoamifyException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, cause);
    this.status = status;
    this.errorCode = errorCode;
    this.body = body;
    this.headers = headers == null ? Collections.emptyMap() : Collections.unmodifiableMap(headers);
  }

  /**
   * The error for an answer with this status ({@code null} or 0: no answer arrived), as the named subclass that
   * matches it.
   */
  public static RoamifyException forStatus(Integer status, String message, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    if (status == null || status == 0) {
      return new ApiConnectionException(message, status, errorCode, body, headers, cause);
    }
    int s = status;
    if (s >= 500) {
      return new InternalServerException(message, status, errorCode, body, headers, cause);
    }
    switch (s) {
      case 400:
        return new BadRequestException(message, status, errorCode, body, headers, cause);
      case 401:
        return new AuthenticationException(message, status, errorCode, body, headers, cause);
      case 403:
        return new PermissionDeniedException(message, status, errorCode, body, headers, cause);
      case 404:
        // An unknown access token answers 404 "API key not found".
        if ("API_KEY_NOT_FOUND".equals(errorCode)
            || (message != null && message.toLowerCase(Locale.ROOT).contains("api key not found"))) {
          return new AuthenticationException(message, status, errorCode, body, headers, cause);
        }
        return new NotFoundException(message, status, errorCode, body, headers, cause);
      case 409:
        return new ConflictException(message, status, errorCode, body, headers, cause);
      case 422:
        return new UnprocessableEntityException(message, status, errorCode, body, headers, cause);
      case 429:
        return new RateLimitException(message, status, errorCode, body, headers, cause);
      default:
        return new RoamifyException(message, status, errorCode, body, headers, cause);
    }
  }

  /**
   * The error for a request that got no answer: an {@link ApiTimeoutException} when it timed out
   * ({@link HttpTimeoutException}, {@link SocketTimeoutException} or {@link TimeoutException} anywhere in the cause
   * chain), else an {@link ApiConnectionException}.
   */
  public static ApiConnectionException forNetworkError(Throwable cause) {
    String text = cause == null ? null : cause.getMessage();
    String detail = text == null || text.isEmpty()
        ? (cause == null ? "no answer" : cause.getClass().getSimpleName()) : text;
    if (isTimeout(cause)) {
      return new ApiTimeoutException("Request timed out: " + detail, null, null, null, null, cause);
    }
    return new ApiConnectionException("Network error: " + detail, null, null, null, null, cause);
  }

  private static boolean isTimeout(Throwable error) {
    for (Throwable e = error; e != null; e = e.getCause() == e ? null : e.getCause()) {
      if (e instanceof HttpTimeoutException || e instanceof SocketTimeoutException || e instanceof TimeoutException) {
        return true;
      }
    }
    return false;
  }

  /** The HTTP status, or {@code null} when no answer came (network error). */
  public Integer getStatus() {
    return status;
  }

  /** The API's error code, for example {@code REFUND_NOT_ELIGIBLE} on the refund endpoints; {@code null} when there is none. */
  public String getErrorCode() {
    return errorCode;
  }

  /**
   * The parsed JSON body ({@code Map<String, Object>} or {@code List<Object>}), the raw text when it is not JSON, or
   * {@code null}. The instant order's 400 carries a {@code recovery} object here.
   */
  public Object getBody() {
    return body;
  }

  /** The answer's headers (empty for a network error). */
  public Map<String, List<String>> getHeaders() {
    return headers;
  }
}
