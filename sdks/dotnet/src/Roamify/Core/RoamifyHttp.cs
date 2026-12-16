// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using System.Text.Json.Serialization;
using System.Threading;
using System.Threading.Tasks;

namespace Roamify
{
    /// <summary>The transport shared by every resource: auth, User-Agent, timeouts, errors and opt-in retries.</summary>
    internal sealed class RoamifyHttp : IDisposable
    {
        internal const string UserAgent = "roamify-dotnet/" + RoamifyClient.Version;

        private static readonly TimeSpan BaseDelay = TimeSpan.FromMilliseconds(500);
        private static readonly TimeSpan MaxDelay = TimeSpan.FromSeconds(30);

        private readonly string _apiKey;
        private readonly string _baseUrl;
        private readonly HttpClient _client;
        private readonly bool _ownsClient;
        private readonly TimeSpan _timeout;

        internal RoamifyHttp(string apiKey, string baseUrl, RoamifyOptions options)
        {
            _apiKey = apiKey;
            _baseUrl = baseUrl;
            _timeout = options.Timeout;
            MaxRetries = options.MaxRetries;

            if (options.HttpClient != null)
            {
                _client = options.HttpClient;
                _ownsClient = false;
            }
            else
            {
                _client = options.HttpMessageHandler != null
                    ? new HttpClient(options.HttpMessageHandler, disposeHandler: false)
                    : new HttpClient();
                // Timeouts are applied per request (RoamifyOptions.Timeout, RequestOptions.Timeout).
                _client.Timeout = Timeout.InfiniteTimeSpan;
                _ownsClient = true;
            }
        }

        internal int MaxRetries { get; }

        /// <summary>Waits between attempts. Replaced in tests.</summary>
        internal Func<TimeSpan, CancellationToken, Task> Delay { get; set; } = (delay, ct) => Task.Delay(delay, ct);

        /// <summary>Random source for the backoff jitter, in [0, 1). Replaced in tests.</summary>
        internal Func<double> Jitter { get; set; } = () => ThreadSafeRandom.NextDouble();

        /// <summary>JSON settings of the generated models (their converters), shared by requests and responses.</summary>
        internal static JsonSerializerOptions JsonOptions { get; } = CreateJsonOptions();

        internal static T Require<T>(T value, string name)
            where T : class
            => value ?? throw new ArgumentNullException(name);

        internal static string EscapePath(string value, string name)
        {
            if (string.IsNullOrEmpty(value))
            {
                throw new ArgumentException($"{name} must not be empty.", name);
            }

            return Uri.EscapeDataString(value);
        }

        internal async Task<T> SendAsync<T>(
            HttpMethod method,
            string path,
            RoamifyQuery? query,
            object? body,
            RequestOptions? options,
            CancellationToken cancellationToken)
        {
            string url = _baseUrl + path;
            string queryString = query?.ToString() ?? string.Empty;
            if (queryString.Length > 0)
            {
                url += "?" + queryString;
            }

            byte[]? payload = body == null ? null : JsonSerializer.SerializeToUtf8Bytes(body, body.GetType(), JsonOptions);
            TimeSpan timeout = options?.Timeout ?? _timeout;
            bool isGet = method == HttpMethod.Get;

            for (int attempt = 0; ; attempt++)
            {
                bool canRetry = attempt < MaxRetries;
                HttpResponseMessage response;
                using (var timeoutCts = CancellationTokenSource.CreateLinkedTokenSource(cancellationToken))
                {
                    if (timeout != Timeout.InfiniteTimeSpan)
                    {
                        timeoutCts.CancelAfter(timeout);
                    }

                    try
                    {
                        using var request = BuildRequest(method, url, payload);
                        response = await _client.SendAsync(request, HttpCompletionOption.ResponseHeadersRead, timeoutCts.Token)
                            .ConfigureAwait(false);
                    }
                    catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
                    {
                        throw;
                    }
                    catch (Exception ex) when (IsTransportError(ex))
                    {
                        // Only GETs are repeated after a network error: a POST/PUT may have reached the API.
                        if (isGet && canRetry)
                        {
                            await Delay(Backoff(attempt), cancellationToken).ConfigureAwait(false);
                            continue;
                        }

                        bool timedOut = IsTimeout(ex);
                        string message = timedOut
                            ? $"Request to {method} {path} timed out after {timeout.TotalSeconds:0.###} s."
                            : $"Request to {method} {path} failed: {ex.Message}";
                        throw RoamifyException.Create(message, innerException: ex, timedOut: timedOut);
                    }

                    using (response)
                    {
                        string text;
                        try
                        {
                            text = await response.Content.ReadAsStringAsync(timeoutCts.Token).ConfigureAwait(false);
                        }
                        catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
                        {
                            throw;
                        }
                        catch (Exception ex) when (IsTransportError(ex))
                        {
                            if (isGet && canRetry)
                            {
                                await Delay(Backoff(attempt), cancellationToken).ConfigureAwait(false);
                                continue;
                            }

                            bool timedOut = IsTimeout(ex);
                            string message = timedOut
                                ? $"Request to {method} {path} timed out after {timeout.TotalSeconds:0.###} s."
                                : $"Reading the answer to {method} {path} failed: {ex.Message}";
                            throw RoamifyException.Create(message, innerException: ex, timedOut: timedOut);
                        }

                        int status = (int)response.StatusCode;
                        if (status >= 200 && status < 300)
                        {
                            return Decode<T>(text, response, method, path);
                        }

                        bool retryable = status == 429 || (isGet && (status == 500 || status == 502 || status == 503 || status == 504));
                        if (retryable && canRetry)
                        {
                            await Delay(RetryAfter(response) ?? Backoff(attempt), cancellationToken).ConfigureAwait(false);
                            continue;
                        }

                        throw CreateError(response, text);
                    }
                }
            }
        }

        /// <summary>
        /// A failure of the transport: no (complete) answer arrived. A cancellation through the caller's own token is
        /// filtered out before this check and propagates unchanged.
        /// </summary>
        private static bool IsTransportError(Exception ex)
            => ex is HttpRequestException || ex is OperationCanceledException || ex is TimeoutException || ex is System.IO.IOException;

        /// <summary>
        /// A timeout: the per-request timeout fired (a cancellation that was not the caller's), an
        /// <see cref="HttpClient.Timeout"/> of an injected client, or a <see cref="TimeoutException"/> from a handler.
        /// </summary>
        private static bool IsTimeout(Exception ex)
            => ex is OperationCanceledException || ex is TimeoutException || ex.InnerException is TimeoutException;

        private HttpRequestMessage BuildRequest(HttpMethod method, string url, byte[]? payload)
        {
            var request = new HttpRequestMessage(method, url);
            request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", _apiKey);
            request.Headers.TryAddWithoutValidation("User-Agent", UserAgent);
            request.Headers.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
            if (payload != null)
            {
                request.Content = new ByteArrayContent(payload);
                request.Content.Headers.ContentType = new MediaTypeHeaderValue("application/json") { CharSet = "utf-8" };
            }

            return request;
        }

        private static T Decode<T>(string text, HttpResponseMessage response, HttpMethod method, string path)
        {
            try
            {
                T? value = JsonSerializer.Deserialize<T>(string.IsNullOrWhiteSpace(text) ? "{}" : text, JsonOptions);
                if (value == null)
                {
                    throw new JsonException("The answer was null.");
                }

                return value;
            }
            catch (Exception ex) when (ex is JsonException || ex is ArgumentException || ex is InvalidOperationException || ex is FormatException)
            {
                throw RoamifyException.Create(
                    $"Could not decode the answer to {method} {path} as {typeof(T).Name}: {ex.Message}",
                    (int)response.StatusCode,
                    body: ParseBody(text),
                    headers: CollectHeaders(response),
                    innerException: ex);
            }
        }

        internal static RoamifyException CreateError(HttpResponseMessage response, string text)
        {
            int status = (int)response.StatusCode;
            object? body = ParseBody(text);
            string? message = null;
            string? code = null;
            if (body is JsonElement element && element.ValueKind == JsonValueKind.Object)
            {
                message = StringProperty(element, "message") ?? StringProperty(element, "error");
                code = StringProperty(element, "code");
            }

            if (string.IsNullOrEmpty(message))
            {
                message = string.IsNullOrEmpty(response.ReasonPhrase) ? $"HTTP {status}" : response.ReasonPhrase;
            }

            return RoamifyException.Create(message!, status, code, body, CollectHeaders(response));
        }

        private static string? StringProperty(JsonElement element, string name)
            => element.TryGetProperty(name, out var value) && value.ValueKind == JsonValueKind.String ? value.GetString() : null;

        private static object? ParseBody(string text)
        {
            if (string.IsNullOrWhiteSpace(text))
            {
                return text;
            }

            try
            {
                using var document = JsonDocument.Parse(text);
                return document.RootElement.Clone();
            }
            catch (JsonException)
            {
                return text;
            }
        }

        private static IReadOnlyDictionary<string, IReadOnlyList<string>> CollectHeaders(HttpResponseMessage response)
        {
            var headers = new Dictionary<string, IReadOnlyList<string>>(StringComparer.OrdinalIgnoreCase);
            foreach (var header in response.Headers.Concat(response.Content.Headers))
            {
                headers[header.Key] = header.Value.ToList();
            }

            return headers;
        }

        /// <summary>Full-jitter exponential backoff: random in [0, min(30 s, 500 ms * 2^attempt)].</summary>
        internal TimeSpan Backoff(int attempt)
        {
            double ceiling = Math.Min(MaxDelay.TotalMilliseconds, BaseDelay.TotalMilliseconds * Math.Pow(2, attempt));
            return TimeSpan.FromMilliseconds(Jitter() * ceiling);
        }

        /// <summary>The <c>Retry-After</c> delay (seconds or HTTP date), capped at 30 s; null when absent or unreadable.</summary>
        internal static TimeSpan? RetryAfter(HttpResponseMessage response)
        {
            if (!response.Headers.TryGetValues("Retry-After", out var values))
            {
                return null;
            }

            string? raw = values.FirstOrDefault()?.Trim();
            if (string.IsNullOrEmpty(raw))
            {
                return null;
            }

            TimeSpan delay;
            if (double.TryParse(raw, NumberStyles.Float, CultureInfo.InvariantCulture, out double seconds))
            {
                delay = TimeSpan.FromSeconds(Math.Max(0, seconds));
            }
            else if (DateTimeOffset.TryParse(raw, CultureInfo.InvariantCulture, DateTimeStyles.AssumeUniversal, out var date))
            {
                delay = date - DateTimeOffset.UtcNow;
                if (delay < TimeSpan.Zero)
                {
                    delay = TimeSpan.Zero;
                }
            }
            else
            {
                return null;
            }

            return delay > MaxDelay ? MaxDelay : delay;
        }

        private static JsonSerializerOptions CreateJsonOptions()
        {
            var options = new JsonSerializerOptions
            {
                PropertyNameCaseInsensitive = false,
                NumberHandling = JsonNumberHandling.AllowReadingFromString,
            };

            options.Converters.Add(new Client.DateTimeJsonConverter());
            options.Converters.Add(new Client.DateTimeNullableJsonConverter());
            options.Converters.Add(new Client.DateOnlyJsonConverter());
            options.Converters.Add(new Client.DateOnlyNullableJsonConverter());

            // Every generated model and enum comes with its own converter; register them all so a new model needs no change here.
            var converters = typeof(RoamifyHttp).Assembly.GetTypes()
                .Where(t => t.Namespace == "Roamify.Model" && !t.IsAbstract && typeof(JsonConverter).IsAssignableFrom(t)
                    && t.GetConstructor(Type.EmptyTypes) != null)
                .OrderBy(t => t.FullName, StringComparer.Ordinal);
            foreach (var type in converters)
            {
                options.Converters.Add((JsonConverter)Activator.CreateInstance(type)!);
            }

            return options;
        }

        public void Dispose()
        {
            if (_ownsClient)
            {
                _client.Dispose();
            }
        }

        private static class ThreadSafeRandom
        {
            [ThreadStatic]
            private static Random? _local;

            public static double NextDouble() => (_local ??= new Random()).NextDouble();
        }
    }
}
