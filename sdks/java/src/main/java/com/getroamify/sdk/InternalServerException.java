// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** An answer with status 500 or above. Still a {@link RoamifyException}, with the same fields. */
public class InternalServerException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public InternalServerException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
