// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.time.Duration;

/** Options for one call, passed as the last argument: {@code roamify.orders().createInstant(body, new RequestOptions().timeout(Duration.ofSeconds(120)))}. */
public final class RequestOptions {
  private Duration timeout;

  /** The timeout of this call, instead of the client's (default 60 seconds). */
  public RequestOptions timeout(Duration timeout) {
    if (timeout != null && (timeout.isZero() || timeout.isNegative())) {
      throw new IllegalArgumentException("timeout must be above 0");
    }
    this.timeout = timeout;
    return this;
  }

  public Duration getTimeout() {
    return timeout;
  }
}
