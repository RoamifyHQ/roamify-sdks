using System.Net;
using System.Net.Http.Headers;
using System.Text;

namespace Roamify.Tests;

/// <summary>An HttpMessageHandler that records requests and answers from a queue (no network).</summary>
internal sealed class FakeHandler : HttpMessageHandler
{
    private readonly Queue<Func<HttpRequestMessage, Task<HttpResponseMessage>>> _answers = new();

    public List<RecordedRequest> Requests { get; } = new();

    /// <summary>Answers every request not covered by the queue.</summary>
    public Func<HttpRequestMessage, CancellationToken, Task<HttpResponseMessage>>? Fallback { get; set; }

    public FakeHandler Respond(HttpStatusCode status, string body, string contentType = "application/json", Action<HttpResponseMessage>? configure = null)
    {
        _answers.Enqueue(_ =>
        {
            var response = Json(status, body, contentType);
            configure?.Invoke(response);
            return Task.FromResult(response);
        });
        return this;
    }

    public FakeHandler Throw(Exception exception)
    {
        _answers.Enqueue(_ => Task.FromException<HttpResponseMessage>(exception));
        return this;
    }

    public static HttpResponseMessage Json(HttpStatusCode status, string body, string contentType = "application/json")
        => new(status) { Content = new StringContent(body, Encoding.UTF8, contentType) };

    protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
    {
        string? body = request.Content == null ? null : await request.Content.ReadAsStringAsync(cancellationToken);
        Requests.Add(new RecordedRequest(request.Method, request.RequestUri!, request.Headers, body));
        if (_answers.Count > 0)
        {
            return await _answers.Dequeue()(request);
        }

        if (Fallback != null)
        {
            return await Fallback(request, cancellationToken);
        }

        throw new InvalidOperationException("FakeHandler: no answer queued for " + request.Method + " " + request.RequestUri);
    }
}

internal sealed record RecordedRequest(HttpMethod Method, Uri Uri, HttpRequestHeaders Headers, string? Body)
{
    public string PathAndQuery => Uri.PathAndQuery;

    public string? Header(string name) => Headers.TryGetValues(name, out var values) ? string.Join(",", values) : null;
}

internal static class TestClient
{
    public const string Key = "test_key_123";

    public static (RoamifyClient Client, FakeHandler Handler, List<TimeSpan> Delays) Create(int maxRetries = 0, Action<RoamifyOptions>? configure = null)
    {
        var handler = new FakeHandler();
        var options = new RoamifyOptions
        {
            ApiKey = Key,
            BaseUrl = "http://roamify.test",
            HttpMessageHandler = handler,
            MaxRetries = maxRetries,
        };
        configure?.Invoke(options);
        var client = new RoamifyClient(options);
        var delays = new List<TimeSpan>();
        client.Http.Delay = (delay, _) =>
        {
            delays.Add(delay);
            return Task.CompletedTask;
        };
        client.Http.Jitter = () => 1.0;
        return (client, handler, delays);
    }
}
