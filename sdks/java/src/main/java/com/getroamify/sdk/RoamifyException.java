// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.util.Collections;
import java.util.List;
import java.util.Map;

/**
 * The one error every Roamify call throws: a non-2xx answer, or a network error ({@link #getStatus()} is {@code null}
 * and {@link #getCause()} is the original error).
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
