using System.Net;
using Roamify.Model;
using Xunit;

namespace Roamify.Tests;

[Collection("environment variables")]
public class ClientTests
{
    private static RoamifyClient Make(Action<RoamifyOptions> configure, FakeHandler handler)
    {
        var options = new RoamifyOptions { ApiKey = TestClient.Key, HttpMessageHandler = handler };
        configure(options);
        return new RoamifyClient(options);
    }

    [Fact]
    public async Task DefaultsToProduction()
    {
        var handler = new FakeHandler().Respond(HttpStatusCode.OK, "{\"status\":\"success\",\"data\":{\"balance\":10}}");
        using var client = Make(_ => { }, handler);
        Assert.Equal(RoamifyEnvironment.Production, client.Environment);
        Assert.Equal("https://api.getroamify.com", client.BaseUrl);
        await client.Balance.GetAsync();
        Assert.Equal("https://api.getroamify.com/api/balance", handler.Requests.Single().Uri.AbsoluteUri);
    }

    [Fact]
    public async Task DevelopmentEnvironment()
    {
        var handler = new FakeHandler().Respond(HttpStatusCode.OK, "{}");
        using var client = Make(o => o.Environment = RoamifyEnvironment.Development, handler);
        Assert.Equal("https://api-dev.getroamify.com", client.BaseUrl);
        await client.Balance.GetAsync();
        Assert.Equal("https://api-dev.getroamify.com/api/balance", handler.Requests.Single().Uri.AbsoluteUri);
    }

    [Fact]
    public async Task BaseUrlOverridesEnvironment()
    {
        var handler = new FakeHandler().Respond(HttpStatusCode.OK, "{}");
        using var client = Make(o =>
        {
            o.Environment = RoamifyEnvironment.Development;
            o.BaseUrl = "http://localhost:4010/";
        }, handler);
        Assert.Equal("http://localhost:4010", client.BaseUrl);
        await client.Balance.GetAsync();
        Assert.Equal("http://localhost:4010/api/balance", handler.Requests.Single().Uri.AbsoluteUri);
    }

    [Fact]
    public void UnknownEnvironmentIsRejected()
    {
        Assert.Throws<ArgumentOutOfRangeException>(() =>
            new RoamifyClient(new RoamifyOptions { ApiKey = "k", Environment = (RoamifyEnvironment)42 }));
    }

    [Fact]
    public void InvalidBaseUrlIsRejected()
    {
        Assert.Throws<ArgumentException>(() => new RoamifyClient(new RoamifyOptions { ApiKey = "k", BaseUrl = "not a url" }));
    }

    [Fact]
    public void MissingApiKeyFailsClearly()
    {
        var previous = Environment.GetEnvironmentVariable("ROAMIFY_API_KEY");
        try
        {
            Environment.SetEnvironmentVariable("ROAMIFY_API_KEY", null);
            var error = Assert.Throws<ArgumentException>(() => new RoamifyClient(new RoamifyOptions()));
            Assert.Contains("ROAMIFY_API_KEY", error.Message);
        }
        finally
        {
            Environment.SetEnvironmentVariable("ROAMIFY_API_KEY", previous);
        }
    }

    [Fact]
    public async Task ApiKeyDefaultsToEnvironmentVariable()
    {
        var previous = Environment.GetEnvironmentVariable("ROAMIFY_API_KEY");
        try
        {
            Environment.SetEnvironmentVariable("ROAMIFY_API_KEY", "from_env");
            var handler = new FakeHandler().Respond(HttpStatusCode.OK, "{}");
            using var client = new RoamifyClient(new RoamifyOptions { HttpMessageHandler = handler });
            await client.Balance.GetAsync();
            Assert.Equal("Bearer from_env", handler.Requests.Single().Header("Authorization"));
        }
        finally
        {
            Environment.SetEnvironmentVariable("ROAMIFY_API_KEY", previous);
        }
    }

    [Fact]
    public async Task SendsBearerAuthAndUserAgent()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, "{}").Respond(HttpStatusCode.OK, "{}");
        using (client)
        {
            await client.Balance.GetAsync();
            await client.Health.CheckAsync(); // public endpoint: the key is sent anyway
        }

        foreach (var request in handler.Requests)
        {
            Assert.Equal("Bearer " + TestClient.Key, request.Header("Authorization"));
            Assert.Equal("roamify-dotnet/0.2.0", request.Header("User-Agent"));
            Assert.Equal("application/json", request.Header("Accept"));
        }
    }

    [Fact]
    public async Task SendsModelBodyAsJson()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, "{\"status\":\"success\",\"data\":{\"id\":\"o1\"}}");
        using (client)
        {
            await client.Orders.CreateAsync(new CreateEsimOrderRequest(new List<OrderItemInput> { new("esim-japan-7days-1gb", 1) })
            {
                ReferenceId = "my-ref-1",
            });
        }

        var request = handler.Requests.Single();
        Assert.Equal(HttpMethod.Post, request.Method);
        Assert.Equal("/api/esim/order", request.PathAndQuery);
        Assert.Equal("{\"items\":[{\"packageId\":\"esim-japan-7days-1gb\",\"quantity\":1}],\"referenceId\":\"my-ref-1\"}", request.Body);
    }

    [Fact]
    public async Task PerCallTimeout()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Fallback = async (_, ct) =>
        {
            await Task.Delay(TimeSpan.FromSeconds(5), ct);
            return FakeHandler.Json(HttpStatusCode.OK, "{}");
        };
        using (client)
        {
            var error = await Assert.ThrowsAsync<ApiTimeoutException>(() =>
                client.Balance.GetAsync(options: new RequestOptions { Timeout = TimeSpan.FromMilliseconds(50) }));
            Assert.Null(error.Status);
            Assert.Contains("timed out", error.Message);
            Assert.IsAssignableFrom<OperationCanceledException>(error.InnerException);
        }
    }

    [Fact]
    public async Task CallerCancellationIsNotWrapped()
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
            await Assert.ThrowsAnyAsync<OperationCanceledException>(() => client.Balance.GetAsync(cts.Token));
        }
    }
}
