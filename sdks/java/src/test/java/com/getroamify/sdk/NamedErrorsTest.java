package com.getroamify.sdk;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.SocketTimeoutException;
import java.net.http.HttpTimeoutException;
import java.time.Duration;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

class NamedErrorsTest {
  private static final List<Class<? extends RoamifyException>> NAMED = List.of(
      BadRequestException.class, AuthenticationException.class, PermissionDeniedException.class,
      NotFoundException.class, ConflictException.class, UnprocessableEntityException.class,
      RateLimitException.class, InternalServerException.class, ApiConnectionException.class,
      ApiTimeoutException.class);

  static Stream<Arguments> rows() {
    return Stream.of(
        Arguments.of(400, "{\"error\":\"\\\"pageSize\\\" must be less than or equal to 250\"}", null, BadRequestException.class),
        Arguments.of(401, "{\"message\":\"Unauthorized\",\"status\":\"failed\"}", null, AuthenticationException.class),
        Arguments.of(403, "{\"message\":\"Forbidden\",\"status\":\"failed\"}", null, PermissionDeniedException.class),
        Arguments.of(404, "{\"message\":\"eSIM not found\",\"status\":\"failed\"}", null, NotFoundException.class),
        Arguments.of(404, "{\"message\":\"API key not found\",\"status\":\"failed\"}", null, AuthenticationException.class),
        Arguments.of(404, "{\"message\":\"Error: API KEY NOT FOUND.\",\"status\":\"failed\"}", null, AuthenticationException.class),
        Arguments.of(404, "{\"message\":\"Unknown token\",\"status\":\"failed\",\"code\":\"API_KEY_NOT_FOUND\"}",
            "API_KEY_NOT_FOUND", AuthenticationException.class),
        Arguments.of(409, "{\"message\":\"referenceId already used\",\"status\":\"failed\"}", null, ConflictException.class),
        Arguments.of(422, "{\"message\":\"This eSIM can no longer be refunded\",\"status\":\"failed\",\"code\":\"REFUND_NOT_ELIGIBLE\"}",
            "REFUND_NOT_ELIGIBLE", UnprocessableEntityException.class),
        Arguments.of(429, "{\"message\":\"Too many requests\",\"status\":\"failed\"}", null, RateLimitException.class),
        Arguments.of(500, "{\"error\":\"Internal error\"}", null, InternalServerException.class),
        Arguments.of(502, "{\"message\":\"Bad gateway\"}", null, InternalServerException.class),
        Arguments.of(503, "{\"message\":\"Unavailable\"}", null, InternalServerException.class),
        Arguments.of(418, "{\"message\":\"I'm a teapot\"}", null, RoamifyException.class),
        Arguments.of(405, "{\"message\":\"Method not allowed\"}", null, RoamifyException.class));
  }

  @ParameterizedTest(name = "{0} {1} -> {3}")
  @MethodSource("rows")
  void statusPicksTheNamedError(int status, String body, String code, Class<? extends RoamifyException> expected)
      throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(status, body, Map.of("X-Request-Id", "req_1"));
      RoamifyException e = assertThrows(RoamifyException.class, () -> server.client().build().balance().get());
      assertSame(expected, e.getClass());
      assertEquals(status, e.getStatus());
      assertEquals(code, e.getErrorCode());
      assertInstanceOf(Map.class, e.getBody());
      Map<?, ?> parsed = (Map<?, ?>) e.getBody();
      Object message = parsed.containsKey("message") ? parsed.get("message") : parsed.get("error");
      assertEquals(message, e.getMessage());
      assertEquals("req_1", e.getHeaders().entrySet().stream()
          .filter(h -> h.getKey().equalsIgnoreCase("X-Request-Id")).findFirst().get().getValue().get(0));
    }
  }

  @Test
  void everyNamedErrorIsTheBaseError() {
    for (Class<? extends RoamifyException> type : NAMED) {
      assertTrue(RoamifyException.class.isAssignableFrom(type) && type != RoamifyException.class, type.getName());
      assertEquals(RoamifyException.class.getPackageName(), type.getPackageName());
    }
    assertTrue(ApiConnectionException.class.isAssignableFrom(ApiTimeoutException.class));
    RoamifyException e = new NotFoundException("m", 404, "C", Map.of("x", 1), Map.of("H", List.of("v")), null);
    assertEquals("m", e.getMessage());
    assertEquals(404, e.getStatus());
    assertEquals("C", e.getErrorCode());
    assertEquals(Map.of("x", 1), e.getBody());
    assertEquals(List.of("v"), e.getHeaders().get("H"));
  }

  @Test
  void forStatusWithoutAnAnswerIsAConnectionError() {
    assertSame(ApiConnectionException.class, RoamifyException.forStatus(null, "m", null, null, null, null).getClass());
    assertSame(ApiConnectionException.class, RoamifyException.forStatus(0, "m", null, null, null, null).getClass());
  }

  @Test
  void forNetworkErrorTellsTimeoutsApart() {
    IOException refused = new java.net.ConnectException("Connection refused");
    assertSame(ApiConnectionException.class, RoamifyException.forNetworkError(refused).getClass());
    assertInstanceOf(ApiTimeoutException.class, RoamifyException.forNetworkError(new HttpTimeoutException("request timed out")));
    assertInstanceOf(ApiTimeoutException.class,
        RoamifyException.forNetworkError(new IOException("wrapped", new SocketTimeoutException("Read timed out"))));
  }

  @Test
  void networkErrorIsAConnectionError() throws IOException {
    int port;
    try (ServerSocket socket = new ServerSocket(0)) {
      port = socket.getLocalPort();
    }
    Roamify roamify = Roamify.builder().apiKey("k").baseUrl("http://127.0.0.1:" + port).build();
    RoamifyException e = assertThrows(RoamifyException.class, () -> roamify.balance().get());
    assertSame(ApiConnectionException.class, e.getClass());
    assertNull(e.getStatus());
    assertInstanceOf(IOException.class, e.getCause());
    assertTrue(e.getMessage().startsWith("Network error"));
  }

  @Test
  void timeoutIsATimeoutError() throws IOException {
    // A local socket that accepts the connection (backlog) but never answers.
    try (ServerSocket socket = new ServerSocket(0, 50, InetAddress.getByName("127.0.0.1"))) {
      Roamify roamify = Roamify.builder().apiKey("k").baseUrl("http://127.0.0.1:" + socket.getLocalPort())
          .timeout(Duration.ofMillis(300)).build();
      RoamifyException e = assertThrows(RoamifyException.class, () -> roamify.balance().get());
      assertInstanceOf(ApiTimeoutException.class, e);
      assertInstanceOf(ApiConnectionException.class, e);
      assertNull(e.getStatus());
      assertNotNull(e.getCause());
      assertInstanceOf(HttpTimeoutException.class, e.getCause());
      assertTrue(e.getMessage().startsWith("Request timed out"));
    }
  }
}
