// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** An answer with status 400 (for example a validation error, or the instant order's 400 with a {@code recovery} body). Still a {@link RoamifyException}, with the same fields. */
public class BadRequestException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public BadRequestException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
