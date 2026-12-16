// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** The request timed out before an answer arrived; also an {@link ApiConnectionException}. Still a {@link RoamifyException}, with the same fields. */
public class ApiTimeoutException extends ApiConnectionException {
  private static final long serialVersionUID = 1L;

  public ApiTimeoutException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
