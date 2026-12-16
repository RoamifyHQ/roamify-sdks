using System.Net;
using System.Text.Json;
using Xunit;

namespace Roamify.Tests;

public class ErrorTests
{
    [Fact]
    public async Task MessageAndFailedStatusForm()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.NotFound, "{\"message\":\"API key not found\",\"status\":\"failed\"}",
            configure: r => r.Headers.Add("X-Request-Id", "req-1"));
        using (client)
        {
            var error = await Assert.ThrowsAsync<AuthenticationException>(() => client.Balance.GetAsync());
            Assert.Equal(404, error.Status);
            Assert.Equal("API key not found", error.Message);
            Assert.Null(error.ErrorCode);
            Assert.Equal("failed", error.BodyJson!.Value.GetProperty("status").GetString());
            Assert.Equal(new[] { "req-1" }, error.Headers["x-request-id"]);
        }
    }

    [Fact]
    public async Task RefundFormWithCode()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.UnprocessableEntity,
            "{\"message\":\"The eSIM cannot be refunded\",\"status\":\"failed\",\"code\":\"REFUND_NOT_ELIGIBLE\",\"reasons\":[{\"code\":\"DATA_USED\",\"message\":\"Data was used\"}]}");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() =>
                client.Refunds.CreateAsync(new Dictionary<string, object?> { ["iccid"] = "8940", ["productType"] = "esim", ["reason"] = "OTHER" }));
            Assert.Equal(422, error.Status);
            Assert.Equal("REFUND_NOT_ELIGIBLE", error.ErrorCode);
            Assert.Equal("The eSIM cannot be refunded", error.Message);
            Assert.Equal("DATA_USED", error.BodyJson!.Value.GetProperty("reasons")[0].GetProperty("code").GetString());
        }
    }

    [Fact]
    public async Task ValidationErrorForm()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.BadRequest, "{\"error\":\"\\\"packageId\\\" is required\"}");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() =>
                client.Orders.CreateAsync(new Dictionary<string, object?> { ["items"] = new object[] { new { quantity = 1 } } }));
            Assert.Equal(400, error.Status);
            Assert.Equal("\"packageId\" is required", error.Message);
            Assert.Null(error.ErrorCode);
        }
    }

    [Fact]
    public async Task InstantOrderRecoveryIsInBody()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.BadRequest,
            "{\"message\":\"This package needs a travel date\",\"status\":\"failed\",\"recovery\":{\"orderId\":\"o1\",\"referenceId\":\"my-ref-1\",\"hint\":\"Apply with a startDate\"}}");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() =>
                client.Orders.CreateInstantAsync(new Dictionary<string, object?> { ["items"] = Array.Empty<object>() }));
            Assert.Equal("o1", error.BodyJson!.Value.GetProperty("recovery").GetProperty("orderId").GetString());
        }
    }

    [Fact]
    public async Task NonJsonErrorUsesReasonPhrase()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.BadGateway, "upstream down", "text/plain");
        using (client)
        {
            var error = await Assert.ThrowsAnyAsync<RoamifyException>(() => client.Esims.ListCountriesAsync());
            Assert.Equal(502, error.Status);
            Assert.Equal("Bad Gateway", error.Message);
            Assert.Equal("upstream down", error.Body);
        }
    }

    [Fact]
    public async Task NetworkError()
    {
        var (client, handler, _) = TestClient.Create();
        var cause = new HttpRequestException("connection refused");
        handler.Throw(cause);
        using (client)
        {
            var error = await Assert.ThrowsAsync<ApiConnectionException>(() => client.Balance.GetAsync());
            Assert.Null(error.Status);
            Assert.Same(cause, error.InnerException);
            Assert.Null(error.ErrorCode);
            Assert.Null(error.Body);
            Assert.Contains("connection refused", error.Message);
        }
    }
}
