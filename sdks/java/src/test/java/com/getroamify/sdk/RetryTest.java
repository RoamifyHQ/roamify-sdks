package com.getroamify.sdk;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.getroamify.sdk.model.BalanceResponse;
import com.getroamify.sdk.model.CreateEsimOrderRequest;
import com.getroamify.sdk.model.OrderItemInput;
import java.io.IOException;
import java.net.ConnectException;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class RetryTest {
  private final List<Long> sleeps = new CopyOnWriteArrayList<>();

  @BeforeEach
  void noRealSleeping() {
    Retry.sleeper = sleeps::add;
  }

  @AfterEach
  void restore() {
    Retry.sleeper = ms -> { };
  }

  private static CreateEsimOrderRequest order() {
    return new CreateEsimOrderRequest().referenceId("r1").addItemsItem(new OrderItemInput().packageId("p").quantity(1));
  }

  @Test
  void retries429ThenSucceedsOnPost() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(429, "{\"message\":\"Too many requests\",\"status\":\"failed\"}");
      server.answer(200, "{\"status\":\"success\",\"data\":{\"id\":\"ord_1\"}}");
      assertEquals("ord_1", server.client().maxRetries(2).build().orders().create(order()).getData().getId());
      assertEquals(2, server.requests.size());
      assertEquals("POST", server.requests.get(1).method);
      assertEquals(server.requests.get(0).body, server.requests.get(1).body);
    }
  }

  @Test
  void retries503ThenSucceedsOnGet() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(503, "{\"error\":\"unavailable\"}");
      server.answer(200, "{\"status\":\"success\",\"data\":{\"balance\":12.5}}");
      BalanceResponse r = server.client().maxRetries(2).build().balance().get();
      assertEquals("success", r.getStatus());
      assertEquals(2, server.requests.size());
      assertEquals(1, sleeps.size());
      assertTrue(sleeps.get(0) >= 0 && sleeps.get(0) <= 500, "first backoff is within 0..500 ms: " + sleeps);
    }
  }

  @Test
  void neverRetries503OnPost() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(503, "{\"error\":\"unavailable\"}");
      server.answer(200, "{\"status\":\"success\"}");
      RoamifyException e = assertThrows(RoamifyException.class,
          () -> server.client().maxRetries(3).build().orders().create(order()));
      assertEquals(503, e.getStatus());
      assertEquals(1, server.requests.size());
    }
  }

  @Test
  void honoursRetryAfterSecondsAndCapsIt() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(429, "{}", Map.of("Retry-After", "2"));
      server.answer(429, "{}", Map.of("Retry-After", "120"));
      server.answer(200, "{\"status\":\"success\"}");
      server.client().maxRetries(2).build().balance().get();
      assertEquals(List.of(2000L, 30000L), sleeps);
    }
  }

  @Test
  void honoursRetryAfterDate() {
    String in10s = ZonedDateTime.now(ZoneOffset.UTC).plusSeconds(10).format(DateTimeFormatter.RFC_1123_DATE_TIME);
    long ms = Retry.delayMillis(0, in10s);
    assertTrue(ms > 8000 && ms <= 10000, "delay " + ms);
    assertEquals(0L, Retry.delayMillis(0, "Wed, 21 Oct 2015 07:28:00 GMT"));
    assertNull(Retry.retryAfterMillis("soon"));
    for (int attempt = 0; attempt < 20; attempt++) {
      long d = Retry.delayMillis(attempt, null);
      assertTrue(d >= 0 && d <= Math.min(30000, 500L << Math.min(attempt, 16)));
    }
  }

  @Test
  void zeroRetriesMeansOneAttempt() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(429, "{\"message\":\"slow down\",\"status\":\"failed\"}");
      server.answer(200, "{\"status\":\"success\"}");
      RoamifyException e = assertThrows(RoamifyException.class, () -> server.client().build().balance().get());
      assertEquals(429, e.getStatus());
      assertEquals(1, server.requests.size());
      assertTrue(sleeps.isEmpty());
    }
  }

  @Test
  void stopsAfterMaxRetries() throws Exception {
    try (TestServer server = new TestServer()) {
      for (int i = 0; i < 4; i++) {
        server.answer(500, "{\"error\":\"boom\"}");
      }
      RoamifyException e = assertThrows(RoamifyException.class,
          () -> server.client().maxRetries(2).build().balance().get());
      assertEquals(500, e.getStatus());
      assertEquals("boom", e.getMessage());
      assertEquals(3, server.requests.size());
    }
  }

  @Test
  void networkErrorsAreRetriedOnGetOnly() throws Exception {
    try (TestServer server = new TestServer()) {
      AtomicInteger failures = new AtomicInteger(1);
      HttpClient real = HttpClient.newHttpClient();
      HttpClient flaky = new RetryingHttpClient(real, 0) {
        @Override
        public <T> HttpResponse<T> send(HttpRequest request, HttpResponse.BodyHandler<T> handler)
            throws IOException, InterruptedException {
          if (failures.getAndDecrement() > 0) {
            throw new ConnectException("connection refused");
          }
          return real.send(request, handler);
        }
      };
      Roamify roamify = server.client().httpClient(flaky).maxRetries(2).build();
      assertEquals("success", roamify.balance().get().getStatus());
      assertEquals(1, server.requests.size());

      failures.set(1);
      RoamifyException e = assertThrows(RoamifyException.class, () -> roamify.orders().create(order()));
      assertNull(e.getStatus());
      assertEquals(1, server.requests.size());
    }
  }
}
