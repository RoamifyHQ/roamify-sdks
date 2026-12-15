// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.time.Duration;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.concurrent.ThreadLocalRandom;
import java.util.function.LongConsumer;

/**
 * Opt-in retries (the client's {@code maxRetries}).
 *
 * <ul>
 *   <li>429 is retried for every method: the API rejects it before the endpoint runs.</li>
 *   <li>Network errors and 500, 502, 503, 504 are retried only for GET. A POST or PUT is never repeated after a 5xx or a
 *       network error, because the first attempt may have created an order, a voucher batch or a policy.</li>
 *   <li>Backoff: 500 ms doubled per attempt with full jitter, at most 30 s. A {@code Retry-After} header (seconds or an
 *       HTTP date) wins, also capped at 30 s.</li>
 * </ul>
 */
public final class Retry {
  public static final long BASE_DELAY_MILLIS = 500;
  public static final long MAX_DELAY_MILLIS = 30_000;

  /** Replaced in tests. Called with the delay in milliseconds. */
  static volatile LongConsumer sleeper = Retry::sleep;

  private Retry() {}

  /** Whether an answer with this status is retried for this method. */
  public static boolean retriesStatus(String method, int status) {
    if (status == 429) {
      return true;
    }
    return "GET".equalsIgnoreCase(method) && (status == 500 || status == 502 || status == 503 || status == 504);
  }

  /** Milliseconds to wait before retry number {@code attempt + 1} (attempt counts from 0). */
  public static long delayMillis(int attempt, String retryAfter) {
    Long fromHeader = retryAfterMillis(retryAfter);
    if (fromHeader != null) {
      return Math.min(fromHeader, MAX_DELAY_MILLIS);
    }
    long ceiling = Math.min(MAX_DELAY_MILLIS, BASE_DELAY_MILLIS << Math.min(attempt, 16));
    return ThreadLocalRandom.current().nextLong(ceiling + 1);
  }

  /** A {@code Retry-After} value (seconds or an HTTP date) in milliseconds, or null when absent or unreadable. */
  public static Long retryAfterMillis(String value) {
    if (value == null || value.trim().isEmpty()) {
      return null;
    }
    String v = value.trim();
    try {
      return Math.max(0, Math.round(Double.parseDouble(v) * 1000));
    } catch (NumberFormatException notSeconds) {
      try {
        ZonedDateTime at = ZonedDateTime.parse(v, DateTimeFormatter.RFC_1123_DATE_TIME);
        return Math.max(0, Duration.between(ZonedDateTime.now(at.getZone()), at).toMillis());
      } catch (DateTimeParseException notDate) {
        return null;
      }
    }
  }

  static void pause(long millis) {
    sleeper.accept(millis);
  }

  private static void sleep(long millis) {
    if (millis <= 0) {
      return;
    }
    try {
      Thread.sleep(millis);
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
    }
  }
}
