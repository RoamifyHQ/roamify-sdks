// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** An answer with status 404 (other than "API key not found", which is an {@link AuthenticationException}). Still a {@link RoamifyException}, with the same fields. */
public class NotFoundException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public NotFoundException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
