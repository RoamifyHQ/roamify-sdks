using System.Net;
using Xunit;

namespace Roamify.Tests;

public class NamedErrorTests
{
    public static TheoryData<int, string, Type> Rows => new()
    {
        { 400, "{\"error\":\"\\\"packageId\\\" is required\"}", typeof(BadRequestException) },
        { 401, "{\"message\":\"Unauthorized\",\"status\":\"failed\"}", typeof(AuthenticationException) },
        { 403, "{\"message\":\"Forbidden\",\"status\":\"failed\"}", typeof(PermissionDeniedException) },
        { 404, "{\"message\":\"Order not found\",\"status\":\"failed\"}", typeof(NotFoundException) },
        { 404, "{\"message\":\"API key not found\",\"status\":\"failed\"}", typeof(AuthenticationException) },
        { 404, "{\"message\":\"Invalid request: API KEY NOT FOUND for this environment\",\"status\":\"failed\"}", typeof(AuthenticationException) },
        { 404, "{\"message\":\"Unknown token\",\"status\":\"failed\",\"code\":\"API_KEY_NOT_FOUND\"}", typeof(AuthenticationException) },
        { 404, "{\"message\":\"Not found\",\"status\":\"failed\",\"code\":\"ORDER_NOT_FOUND\"}", typeof(NotFoundException) },
        { 409, "{\"message\":\"referenceId already used\",\"status\":\"failed\"}", typeof(ConflictException) },
        { 422, "{\"message\":\"The eSIM cannot be refunded\",\"status\":\"failed\",\"code\":\"REFUND_NOT_ELIGIBLE\"}", typeof(UnprocessableEntityException) },
        { 429, "{\"message\":\"slow down\",\"status\":\"failed\"}", typeof(RateLimitException) },
        { 500, "{\"error\":\"boom\"}", typeof(InternalServerException) },
        { 502, "upstream down", typeof(InternalServerException) },
        { 503, "{}", typeof(InternalServerException) },
        { 599, "{}", typeof(InternalServerException) },
        { 418, "{\"message\":\"I'm a teapot\",\"status\":\"failed\"}", typeof(RoamifyException) },
        { 402, "{}", typeof(RoamifyException) },
        { 405, "{}", typeof(RoamifyException) },
    };

    [Theory]
    [MemberData(nameof(Rows))]
    public async Task StatusPicksTheNamedException(int status, string body, Type expected)
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond((HttpStatusCode)status, body, body.StartsWith('{') ? "application/json" : "text/plain",
            r => r.Headers.Add("X-Request-Id", "req-9"));
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Balance.GetAsync());
            Assert.Equal(expected, error.GetType());
            Assert.Equal(status, error.Status);
            Assert.Equal(new[] { "req-9" }, error.Headers["x-request-id"]);
            Assert.NotNull(error.Body);
            Assert.False(string.IsNullOrEmpty(error.Message));
        }
    }

    [Fact]
    public async Task NamedExceptionKeepsTheBaseFields()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.UnprocessableEntity,
            "{\"message\":\"The eSIM cannot be refunded\",\"status\":\"failed\",\"code\":\"REFUND_NOT_ELIGIBLE\",\"reasons\":[{\"code\":\"DATA_USED\"}]}");
        using (client)
        {
            var error = await Assert.ThrowsAsync<UnprocessableEntityException>(() =>
                client.Refunds.CreateAsync(new Dictionary<string, object?> { ["iccid"] = "8940", ["productType"] = "esim", ["reason"] = "OTHER" }));
            RoamifyException asBase = error;
            Assert.Equal(422, asBase.Status);
            Assert.Equal("REFUND_NOT_ELIGIBLE", asBase.ErrorCode);
            Assert.Equal("The eSIM cannot be refunded", asBase.Message);
            Assert.Equal("DATA_USED", asBase.BodyJson!.Value.GetProperty("reasons")[0].GetProperty("code").GetString());
        }
    }

    [Fact]
    public async Task CatchByNameWithoutReadingStatus()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.NotFound, "{\"message\":\"Order not found\",\"status\":\"failed\"}");
        using (client)
        {
            string? caught = null;
            try
            {
                await client.Orders.GetAsync(new OrdersGetQuery { ReferenceId = "nope" });
            }
            catch (RateLimitException)
            {
                caught = "rate";
            }
            catch (NotFoundException e)
            {
                caught = "notfound:" + e.Status;
            }

            Assert.Equal("notfound:404", caught);
        }
    }

    [Theory]
    [InlineData(typeof(BadRequestException))]
    [InlineData(typeof(AuthenticationException))]
    [InlineData(typeof(PermissionDeniedException))]
    [InlineData(typeof(NotFoundException))]
    [InlineData(typeof(ConflictException))]
    [InlineData(typeof(UnprocessableEntityException))]
    [InlineData(typeof(RateLimitException))]
    [InlineData(typeof(InternalServerException))]
    [InlineData(typeof(ApiConnectionException))]
    [InlineData(typeof(ApiTimeoutException))]
    public void EveryNamedExceptionIsTheBase(Type type)
    {
        Assert.True(typeof(RoamifyException).IsAssignableFrom(type));
        Assert.Equal("Roamify", type.Namespace);
        Assert.True(type.IsPublic);

        var cause = new InvalidOperationException("cause");
        var headers = new Dictionary<string, IReadOnlyList<string>> { ["X-A"] = new[] { "1" } };
        var error = (RoamifyException)Activator.CreateInstance(type, "msg", 404, "CODE", "body", headers, cause)!;
        Assert.Equal("msg", error.Message);
        Assert.Equal(404, error.Status);
        Assert.Equal("CODE", error.ErrorCode);
        Assert.Equal("body", error.Body);
        Assert.Same(headers, error.Headers);
        Assert.Same(cause, error.InnerException);
    }

    [Fact]
    public void TimeoutIsAConnectionException()
    {
        Assert.True(typeof(ApiConnectionException).IsAssignableFrom(typeof(ApiTimeoutException)));
    }

    [Theory]
    [InlineData(null, false, typeof(ApiConnectionException))]
    [InlineData(0, false, typeof(ApiConnectionException))]
    [InlineData(null, true, typeof(ApiTimeoutException))]
    [InlineData(0, true, typeof(ApiTimeoutException))]
    [InlineData(200, false, typeof(RoamifyException))]
    [InlineData(301, false, typeof(RoamifyException))]
    [InlineData(499, false, typeof(RoamifyException))]
    [InlineData(500, false, typeof(InternalServerException))]
    public void FactoryPicksByStatus(int? status, bool timedOut, Type expected)
    {
        var error = RoamifyException.Create("m", status, timedOut: timedOut);
        Assert.Equal(expected, error.GetType());
        Assert.Equal(status, error.Status);
    }

    [Theory]
    [InlineData("API key not found", null, typeof(AuthenticationException))]
    [InlineData("api key not found", null, typeof(AuthenticationException))]
    [InlineData("Not found", "API_KEY_NOT_FOUND", typeof(AuthenticationException))]
    [InlineData("API key", null, typeof(NotFoundException))]
    [InlineData("Not found", "api_key_not_found_elsewhere", typeof(NotFoundException))]
    public void ApiKeyNotFoundIsAuthentication(string message, string? code, Type expected)
    {
        Assert.Equal(expected, RoamifyException.Create(message, 404, code).GetType());
    }

    [Fact]
    public async Task NetworkErrorIsApiConnectionException()
    {
        var (client, handler, _) = TestClient.Create();
        var cause = new HttpRequestException("connection refused");
        handler.Throw(cause);
        using (client)
        {
            var error = await Assert.ThrowsAsync<ApiConnectionException>(() => client.Balance.GetAsync());
            Assert.Null(error.Status);
            Assert.Same(cause, error.InnerException);
        }
    }

    [Fact]
    public async Task IoErrorIsApiConnectionException()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Throw(new IOException("connection reset"));
        using (client)
        {
            var error = await Assert.ThrowsAsync<ApiConnectionException>(() => client.Orders.CreateAsync(new Dictionary<string, object?>()));
            Assert.Null(error.Status);
        }
    }

    [Fact]
    public async Task ClientTimeoutIsApiTimeoutException()
    {
        var (client, handler, _) = TestClient.Create(configure: o => o.Timeout = TimeSpan.FromMilliseconds(50));
        handler.Fallback = async (_, ct) =>
        {
            await Task.Delay(TimeSpan.FromSeconds(5), ct);
            return FakeHandler.Json(HttpStatusCode.OK, "{}");
        };
        using (client)
        {
            var error = await Assert.ThrowsAsync<ApiTimeoutException>(() => client.Balance.GetAsync());
            Assert.IsAssignableFrom<ApiConnectionException>(error);
            Assert.IsAssignableFrom<RoamifyException>(error);
            Assert.Null(error.Status);
            Assert.Contains("timed out", error.Message);
            Assert.IsAssignableFrom<OperationCanceledException>(error.InnerException);
        }
    }

    [Fact]
    public async Task TimeoutExceptionFromTheHandlerIsApiTimeoutException()
    {
        var (client, handler, _) = TestClient.Create();
        var cause = new TimeoutException("handler gave up");
        handler.Throw(cause);
        using (client)
        {
            var error = await Assert.ThrowsAsync<ApiTimeoutException>(() => client.Balance.GetAsync());
            Assert.Same(cause, error.InnerException);
        }
    }

    [Fact]
    public async Task InjectedHttpClientTimeoutIsApiTimeoutException()
    {
        var handler = new FakeHandler
        {
            Fallback = async (_, ct) =>
            {
                await Task.Delay(TimeSpan.FromSeconds(5), ct);
                return FakeHandler.Json(HttpStatusCode.OK, "{}");
            },
        };
        using var http = new HttpClient(handler) { Timeout = TimeSpan.FromMilliseconds(50) };
        using var client = new RoamifyClient(new RoamifyOptions { ApiKey = TestClient.Key, BaseUrl = "http://roamify.test", HttpClient = http });
        var error = await Assert.ThrowsAsync<ApiTimeoutException>(() => client.Balance.GetAsync());
        Assert.Null(error.Status);
    }

    [Fact]
    public async Task CallerCancellationStaysOperationCanceled()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Fallback = async (_, ct) =>
        {
            await Task.Delay(TimeSpan.FromSeconds(5), ct);
            return FakeHandler.Json(HttpStatusCode.OK, "{}");
        };
        using var cts = new CancellationTokenSource(TimeSpan.FromMilliseconds(50));
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<Exception>(() => client.Balance.GetAsync(cts.Token));
            Assert.IsAssignableFrom<OperationCanceledException>(error);
            Assert.IsNotAssignableFrom<RoamifyException>(error);
        }
    }

    [Fact]
    public async Task RetriedRateLimitStillEndsAsRateLimitException()
    {
        var (client, handler, _) = TestClient.Create(maxRetries: 1);
        handler.Respond(HttpStatusCode.TooManyRequests, "{\"message\":\"slow down\",\"status\":\"failed\"}")
            .Respond(HttpStatusCode.TooManyRequests, "{\"message\":\"slow down\",\"status\":\"failed\"}");
        using (client)
        {
            var error = await Assert.ThrowsAsync<RateLimitException>(() => client.Balance.GetAsync());
            Assert.Equal(429, error.Status);
        }

        Assert.Equal(2, handler.Requests.Count);
    }

    [Fact]
    public async Task UndecodableSuccessIsTheBase()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, "<html>not json</html>", "text/html");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Balance.GetAsync());
            Assert.Equal(typeof(RoamifyException), error.GetType());
            Assert.Equal(200, error.Status);
        }
    }
}
