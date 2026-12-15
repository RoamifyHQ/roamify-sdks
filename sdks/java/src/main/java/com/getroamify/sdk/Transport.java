// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.getroamify.sdk.client.ApiClient;
import com.getroamify.sdk.client.ApiException;
import java.io.IOException;
import java.net.http.HttpClient;
import java.net.http.HttpHeaders;
import java.net.http.HttpRequest;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * The part of the Roamify client that is not one method per route: headers, timeouts, sending through the generated
 * Api classes and turning a failure into a {@link RoamifyException}.
 *
 * <p>Internal: made by {@link Roamify}; public only because the resource classes live in another package.
 */
public final class Transport {
  /** One generated Api call. */
  @FunctionalInterface
  public interface ApiCall<T> {
    T run() throws ApiException;
  }

  private static final class CallContext {
    final Duration timeout;
    final byte[] rawBody;

    CallContext(Duration timeout, byte[] rawBody) {
      this.timeout = timeout;
      this.rawBody = rawBody;
    }
  }

  private static final ThreadLocal<CallContext> CONTEXT = new ThreadLocal<>();

  private final ObjectMapper mapper;
  private final ApiClient apiClient;
  private final String baseUrl;

  Transport(String apiKey, String baseUrl, Duration timeout, HttpClient httpClient, int maxRetries) {
    this.baseUrl = baseUrl;
    this.mapper = ApiClient.createDefaultObjectMapper()
        .configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    HttpClient base = httpClient != null ? httpClient
        : HttpClient.newBuilder().connectTimeout(timeout).followRedirects(HttpClient.Redirect.NORMAL).build();
    final HttpClient http = maxRetries > 0 ? new RetryingHttpClient(base, maxRetries) : base;
    ApiClient client = new ApiClient() {
      @Override
      public HttpClient getHttpClient() {
        return http;
      }
    };
    client.updateBaseUri(baseUrl);
    client.setObjectMapper(mapper);
    client.setReadTimeout(timeout);
    final String authorization = "Bearer " + apiKey;
    client.setRequestInterceptor(builder -> {
      // Sent on every call, also on the public endpoints (the API ignores it there).
      builder.setHeader("Authorization", authorization);
      builder.setHeader("User-Agent", Roamify.USER_AGENT);
      CallContext context = CONTEXT.get();
      if (context == null) {
        return;
      }
      if (context.timeout != null) {
        builder.timeout(context.timeout);
      }
      if (context.rawBody != null) {
        // A body passed as a Map is sent as it is, so a field the model does not know yet still reaches the API.
        String method = builder.copy().build().method();
        builder.method(method, HttpRequest.BodyPublishers.ofByteArray(context.rawBody));
        builder.setHeader("Content-Type", "application/json");
      }
    });
    this.apiClient = client;
  }

  /** The generated ApiClient every resource uses. */
  public ApiClient apiClient() {
    return apiClient;
  }

  String baseUrl() {
    return baseUrl;
  }

  ObjectMapper mapper() {
    return mapper;
  }

  /** Runs one generated call with the per-call options and turns any failure into a {@link RoamifyException}. */
  public <T> T call(String operation, RequestOptions options, Map<String, ?> rawBody, ApiCall<T> call) {
    byte[] raw = null;
    if (rawBody != null) {
      try {
        raw = mapper.writeValueAsBytes(rawBody);
      } catch (JsonProcessingException e) {
        throw new IllegalArgumentException("The body of " + operation + " could not be written as JSON: " + e.getOriginalMessage(), e);
      }
    }
    Duration timeout = options == null ? null : options.getTimeout();
    CONTEXT.set(timeout == null && raw == null ? null : new CallContext(timeout, raw));
    try {
      return call.run();
    } catch (ApiException e) {
      throw toRoamifyException(operation, e);
    } finally {
      CONTEXT.remove();
    }
  }

  /** Fails with a clear message when a required argument is null. */
  public static void require(Object value, String name) {
    if (value == null) {
      throw new IllegalArgumentException(name + " is required");
    }
  }

  private RuntimeException toRoamifyException(String operation, ApiException e) {
    Throwable cause = e.getCause();
    if (cause instanceof JsonProcessingException) {
      return new RoamifyException("The answer of " + operation + " could not be read: "
          + ((JsonProcessingException) cause).getOriginalMessage(), null, null, null, null, cause);
    }
    if (cause instanceof IOException || cause instanceof InterruptedException) {
      return new RoamifyException("Network error: " + describe(cause), null, null, null, null, cause);
    }
    if (e.getResponseHeaders() == null) {
      // Raised by the generated code before sending (a required argument is missing).
      return new IllegalArgumentException(e.getMessage(), e);
    }
    int status = e.getCode();
    String text = e.getResponseBody();
    Object body = text == null || text.isEmpty() ? null : text;
    String message = null;
    String code = null;
    if (text != null && !text.isEmpty()) {
      try {
        Object parsed = mapper.readValue(text, Object.class);
        body = parsed;
        if (parsed instanceof Map) {
          Map<?, ?> map = (Map<?, ?>) parsed;
          message = nonEmptyString(map.get("message"));
          if (message == null) {
            message = nonEmptyString(map.get("error"));
          }
          Object c = map.get("code");
          if (c instanceof String || c instanceof Number) {
            code = c.toString();
          }
        }
      } catch (IOException notJson) {
        body = text;
      }
    }
    if (message == null) {
      message = reasonPhrase(status);
    }
    return new RoamifyException(message, status, code, body, headers(e.getResponseHeaders()), e);
  }

  private static String describe(Throwable cause) {
    String text = cause.getMessage();
    return text == null || text.isEmpty() ? cause.getClass().getSimpleName() : text;
  }

  private static String nonEmptyString(Object value) {
    return value instanceof String && !((String) value).isEmpty() ? (String) value : null;
  }

  private static Map<String, List<String>> headers(HttpHeaders headers) {
    return headers == null ? new HashMap<>() : new HashMap<>(headers.map());
  }

  static String reasonPhrase(int status) {
    switch (status) {
      case 400: return "Bad Request";
      case 401: return "Unauthorized";
      case 403: return "Forbidden";
      case 404: return "Not Found";
      case 409: return "Conflict";
      case 422: return "Unprocessable Entity";
      case 429: return "Too Many Requests";
      case 500: return "Internal Server Error";
      case 502: return "Bad Gateway";
      case 503: return "Service Unavailable";
      case 504: return "Gateway Timeout";
      default: return "HTTP " + status;
    }
  }
}
