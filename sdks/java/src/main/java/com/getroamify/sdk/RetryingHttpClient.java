// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.io.IOException;
import java.io.InputStream;
import java.net.Authenticator;
import java.net.CookieHandler;
import java.net.ProxySelector;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executor;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLParameters;

/** An HttpClient that applies {@link Retry} to {@link #send}. Used only when {@code maxRetries > 0}. */
class RetryingHttpClient extends HttpClient {
  private final HttpClient delegate;
  private final int maxRetries;

  RetryingHttpClient(HttpClient delegate, int maxRetries) {
    this.delegate = delegate;
    this.maxRetries = maxRetries;
  }

  @Override
  public <T> HttpResponse<T> send(HttpRequest request, HttpResponse.BodyHandler<T> handler)
      throws IOException, InterruptedException {
    int attempt = 0;
    while (true) {
      HttpResponse<T> response;
      try {
        response = delegate.send(request, handler);
      } catch (IOException e) {
        if (attempt < maxRetries && "GET".equalsIgnoreCase(request.method())) {
          Retry.pause(Retry.delayMillis(attempt, null));
          attempt++;
          continue;
        }
        throw e;
      }
      if (attempt < maxRetries && Retry.retriesStatus(request.method(), response.statusCode())) {
        long delay = Retry.delayMillis(attempt, response.headers().firstValue("Retry-After").orElse(null));
        discard(response);
        Retry.pause(delay);
        attempt++;
        continue;
      }
      return response;
    }
  }

  private static void discard(HttpResponse<?> response) {
    Object body = response.body();
    if (body instanceof InputStream) {
      try {
        ((InputStream) body).close();
      } catch (IOException ignored) {
        // The answer is dropped anyway.
      }
    }
  }

  /** Not retried: the SDK sends every call with {@link #send}. */
  @Override
  public <T> CompletableFuture<HttpResponse<T>> sendAsync(HttpRequest request, HttpResponse.BodyHandler<T> handler) {
    return delegate.sendAsync(request, handler);
  }

  @Override
  public <T> CompletableFuture<HttpResponse<T>> sendAsync(HttpRequest request, HttpResponse.BodyHandler<T> handler,
      HttpResponse.PushPromiseHandler<T> pushPromiseHandler) {
    return delegate.sendAsync(request, handler, pushPromiseHandler);
  }

  @Override
  public Optional<CookieHandler> cookieHandler() {
    return delegate.cookieHandler();
  }

  @Override
  public Optional<Duration> connectTimeout() {
    return delegate.connectTimeout();
  }

  @Override
  public Redirect followRedirects() {
    return delegate.followRedirects();
  }

  @Override
  public Optional<ProxySelector> proxy() {
    return delegate.proxy();
  }

  @Override
  public SSLContext sslContext() {
    return delegate.sslContext();
  }

  @Override
  public SSLParameters sslParameters() {
    return delegate.sslParameters();
  }

  @Override
  public Optional<Authenticator> authenticator() {
    return delegate.authenticator();
  }

  @Override
  public Version version() {
    return delegate.version();
  }

  @Override
  public Optional<Executor> executor() {
    return delegate.executor();
  }
}
