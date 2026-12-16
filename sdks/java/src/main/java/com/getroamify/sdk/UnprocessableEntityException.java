// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.List;
import java.util.Map;

/** An answer with status 422 (for example {@code REFUND_NOT_ELIGIBLE} on the refund endpoints). Still a {@link RoamifyException}, with the same fields. */
public class UnprocessableEntityException extends RoamifyException {
  private static final long serialVersionUID = 1L;

  public UnprocessableEntityException(String message, Integer status, String errorCode, Object body,
      Map<String, List<String>> headers, Throwable cause) {
    super(message, status, errorCode, body, headers, cause);
  }
}
