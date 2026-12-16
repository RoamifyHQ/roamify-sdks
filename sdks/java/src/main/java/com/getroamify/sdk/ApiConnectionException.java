// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** No answer arrived (a network error): {@link #getStatus()} is {@code null} and {@link #getCause()} is the original error. Still a {@link RoamifyException}, with the same fields. */
public class ApiConnectionException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public ApiConnectionException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
