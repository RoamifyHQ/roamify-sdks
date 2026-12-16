using System.Net;
using System.Net.Http.Headers;
using Xunit;

namespace Roamify.Tests;

public class RetryTests
{
    private static readonly Dictionary<string, object?> OrderBody = new() { ["items"] = new[] { new { packageId = "p1", quantity = 1 } } };

    [Fact]
    public async Task RetriesTooManyRequestsOnPost()
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 2);
        handler.Respond(HttpStatusCode.TooManyRequests, "{\"message\":\"Rate limited\",\"status\":\"failed\"}")
               .Respond(HttpStatusCode.OK, "{\"status\":\"success\",\"data\":{\"id\":\"o1\"}}");
        using (client)
        {
            var order = await client.Orders.CreateAsync(OrderBody);
            Assert.Equal("o1", order.Data!.Id);
        }

        Assert.Equal(2, handler.Requests.Count);
        Assert.All(handler.Requests, r => Assert.Equal(HttpMethod.Post, r.Method));
        Assert.Equal(handler.Requests[0].Body, handler.Requests[1].Body);
        Assert.Equal(new[] { TimeSpan.FromMilliseconds(500) }, delays);
    }

    [Fact]
    public async Task RetriesServiceUnavailableOnGet()
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 3);
        handler.Respond(HttpStatusCode.ServiceUnavailable, "{\"error\":\"down\"}")
               .Respond(HttpStatusCode.InternalServerError, "{\"error\":\"oops\"}")
               .Respond(HttpStatusCode.OK, "{\"status\":\"success\"}");
        using (client)
        {
            await client.Balance.GetAsync();
        }

        Assert.Equal(3, handler.Requests.Count);
        Assert.Equal(new[] { TimeSpan.FromMilliseconds(500), TimeSpan.FromMilliseconds(1000) }, delays);
    }

    [Theory]
    [InlineData(HttpStatusCode.ServiceUnavailable)]
    [InlineData(HttpStatusCode.InternalServerError)]
    [InlineData(HttpStatusCode.BadGateway)]
    [InlineData(HttpStatusCode.GatewayTimeout)]
    public async Task DoesNotRetryServerErrorsOnPost(HttpStatusCode status)
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 3);
        handler.Respond(status, "{\"error\":\"down\"}").Respond(HttpStatusCode.OK, "{}");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Orders.CreateAsync(OrderBody));
            Assert.Equal((int)status, error.Status);
        }

        Assert.Single(handler.Requests);
        Assert.Empty(delays);
    }

    [Fact]
    public async Task DoesNotRetryServerErrorsOnPut()
    {
        var (client, handler, _) = TestClient.Create(maxRetries: 3);
        handler.Respond(HttpStatusCode.ServiceUnavailable, "{\"error\":\"down\"}");
        using (client)
        {
            await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Vouchers.RevokeAsync("v1"));
        }

        Assert.Single(handler.Requests);
    }

    [Fact]
    public async Task NetworkErrorsRetriedOnlyForGet()
    {
        var (client, handler, _) = TestClient.Create(maxRetries: 2);
        handler.Throw(new HttpRequestException("reset")).Respond(HttpStatusCode.OK, "{}");
        handler.Throw(new HttpRequestException("reset"));
        using (client)
        {
            await client.Balance.GetAsync();
            Assert.Equal(2, handler.Requests.Count);

            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Orders.CreateAsync(OrderBody));
            Assert.Null(error.Status);
        }

        Assert.Equal(3, handler.Requests.Count);
    }

    [Fact]
    public async Task HonoursRetryAfterSeconds()
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 1);
        handler.Respond(HttpStatusCode.TooManyRequests, "{}", configure: r => r.Headers.Add("Retry-After", "3"))
               .Respond(HttpStatusCode.OK, "{}");
        using (client)
        {
            await client.Orders.CreateAsync(OrderBody);
        }

        Assert.Equal(new[] { TimeSpan.FromSeconds(3) }, delays);
    }

    [Fact]
    public async Task HonoursRetryAfterDateAndCapsAt30Seconds()
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 2);
        handler.Respond(HttpStatusCode.ServiceUnavailable, "{}", configure: r => r.Headers.RetryAfter = new RetryConditionHeaderValue(DateTimeOffset.UtcNow.AddSeconds(10)))
               .Respond(HttpStatusCode.TooManyRequests, "{}", configure: r => r.Headers.Add("Retry-After", "120"))
               .Respond(HttpStatusCode.OK, "{}");
        using (client)
        {
            await client.Balance.GetAsync();
        }

        Assert.Equal(2, delays.Count);
        Assert.InRange(delays[0], TimeSpan.FromSeconds(7), TimeSpan.FromSeconds(10));
        Assert.Equal(TimeSpan.FromSeconds(30), delays[1]);
    }

    [Fact]
    public async Task MaxRetriesZeroMeansOneAttempt()
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 0);
        handler.Respond(HttpStatusCode.TooManyRequests, "{\"message\":\"slow down\",\"status\":\"failed\"}").Respond(HttpStatusCode.OK, "{}");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Balance.GetAsync());
            Assert.Equal(429, error.Status);
        }

        Assert.Single(handler.Requests);
        Assert.Empty(delays);
    }

    [Fact]
    public async Task GivesUpAfterMaxRetries()
    {
        var (client, handler, delays) = TestClient.Create(maxRetries: 2);
        handler.Respond(HttpStatusCode.ServiceUnavailable, "{}").Respond(HttpStatusCode.ServiceUnavailable, "{}").Respond(HttpStatusCode.ServiceUnavailable, "{}");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Balance.GetAsync());
            Assert.Equal(503, error.Status);
        }

        Assert.Equal(3, handler.Requests.Count);
        Assert.Equal(2, delays.Count);
    }

    [Fact]
    public void BackoffIsExponentialWithFullJitterAndCapped()
    {
        using var client = new RoamifyClient(new RoamifyOptions { ApiKey = "k" });
        client.Http.Jitter = () => 1.0;
        Assert.Equal(TimeSpan.FromMilliseconds(500), client.Http.Backoff(0));
        Assert.Equal(TimeSpan.FromMilliseconds(4000), client.Http.Backoff(3));
        Assert.Equal(TimeSpan.FromSeconds(30), client.Http.Backoff(10));
        client.Http.Jitter = () => 0.5;
        Assert.Equal(TimeSpan.FromMilliseconds(1000), client.Http.Backoff(2));
    }
}
