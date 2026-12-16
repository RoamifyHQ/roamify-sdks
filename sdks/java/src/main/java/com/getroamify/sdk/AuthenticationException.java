// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** An answer with status 401, or a 404 that says the API key was not found (an unknown access token). Still a {@link RoamifyException}, with the same fields. */
public class AuthenticationException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public AuthenticationException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
