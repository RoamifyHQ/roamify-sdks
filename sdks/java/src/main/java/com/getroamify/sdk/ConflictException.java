// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** An answer with status 409 (for example a reused {@code referenceId}). Still a {@link RoamifyException}, with the same fields. */
public class ConflictException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public ConflictException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
