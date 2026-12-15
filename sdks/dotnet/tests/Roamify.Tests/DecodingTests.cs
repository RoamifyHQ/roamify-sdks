using System.Net;
using System.Text.Json;
using Xunit;

namespace Roamify.Tests;

public class DecodingTests
{
    [Fact]
    public async Task PackagesWithPaginationAndUnknownFields()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, """
        {
          "status": "success",
          "brandNewTopLevel": {"x": 1},
          "data": {
            "packages": [
              {
                "countryName": "Japan",
                "countryCode": "JP",
                "geography": "local",
                "somethingNew": [1, 2, 3],
                "packages": [
                  {
                    "packageId": "esim-japan-7days-1gb-all",
                    "package": "Japan 1GB 7 days",
                    "day": 7,
                    "price": 4.5,
                    "isUnlimited": false,
                    "dataAmount": 1,
                    "dataUnit": "GB",
                    "notes": ["Hotspot allowed"],
                    "futureFlag": true
                  }
                ]
              }
            ]
          },
          "pagination": {"page": 1, "pageSize": 50, "totalItems": 1, "totalPages": 1}
        }
        """);
        using (client)
        {
            var result = await client.Esims.ListPackagesAsync(new EsimsListPackagesQuery { CountryCode = "JP" });
            Assert.Equal("success", result.Status);
            Assert.Equal(1, result.Pagination!.TotalItems);
            var country = result.Data!.Packages![0];
            Assert.Equal("JP", country.CountryCode);
            var package = country.Packages![0];
            Assert.Equal("esim-japan-7days-1gb-all", package.PackageId);
            Assert.Equal(4.5m, package.Price);
            Assert.Equal(new[] { "Hotspot allowed" }, package.Notes);
        }

        Assert.Equal("/api/esim/packages?countryCode=JP", handler.Requests.Single().PathAndQuery);
    }

    [Fact]
    public async Task OrderResponse()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, """
        {"status":"success","data":{"id":"5e3f6c1a","referenceId":"my-ref-1","orderType":"esim","status":"COMPLETED","total":4.5,"currency":"USD",
          "createdAt":1731837539,"items":[{"esimId":"b06036c5","packageId":"esim-japan-7days-1gb-all","type":"esim","price":4.5,"currency":"USD","newItemField":true}],
          "unexpected":"ignored"}}
        """);
        using (client)
        {
            var order = await client.Orders.GetAsync(new OrdersGetQuery { ReferenceId = "my-ref-1" });
            Assert.Equal("5e3f6c1a", order.Data!.Id);
            Assert.Equal("my-ref-1", order.Data.ReferenceId);
            Assert.Equal(4.5m, order.Data.Total);
            Assert.Equal("b06036c5", order.Data.Items![0].EsimId);
        }
    }

    [Fact]
    public async Task ApplyReturnsDataAsPlainJson()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, "{\"status\":\"success\",\"data\":[{\"id\":\"e1\",\"iccid\":\"894000000000029365\",\"newField\":1}]}");
        using (client)
        {
            var result = await client.Esims.ApplyAsync(new Dictionary<string, object?> { ["referenceId"] = "my-ref-1" });
            var data = result.Data!.Value;
            Assert.Equal(JsonValueKind.Array, data.ValueKind);
            Assert.Equal("894000000000029365", data[0].GetProperty("iccid").GetString());
        }
    }

    [Fact]
    public async Task UsageAndRates()
    {
        var (client, handler, _) = TestClient.Create();
        handler
            .Respond(HttpStatusCode.OK, "{\"status\":\"success\",\"data\":{\"iccid\":\"894000000000029365\",\"remainingData\":0.25,\"extra\":{}}}")
            .Respond(HttpStatusCode.OK, "{\"status\":\"success\",\"data\":[{\"source\":\"USD\",\"target\":\"JPY\",\"rate\":151.2,\"datetime\":\"2026-12-01T00:00:00Z\",\"provider\":\"new\"}]}");
        using (client)
        {
            var usage = await client.Esims.GetUsageAsync(new EsimsGetUsageQuery { Iccid = "894000000000029365" });
            Assert.Equal("894000000000029365", usage.Data!.Iccid);
            var rates = await client.ExchangeRates.GetAsync(new ExchangeRatesGetQuery { Source = "USD", Target = "JPY" });
            Assert.Equal("JPY", rates.Data![0].Target);
        }

        Assert.Equal("/api/esim/usage?iccid=894000000000029365", handler.Requests[0].PathAndQuery);
        Assert.Equal("/api/rates?source=USD&target=JPY", handler.Requests[1].PathAndQuery);
    }

    [Fact]
    public async Task UndecodableSuccessBecomesRoamifyException()
    {
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, "<html>not json</html>", "text/html");
        using (client)
        {
            var error = await Assert.ThrowsAsync<RoamifyException>(() => client.Balance.GetAsync());
            Assert.Equal(200, error.Status);
            Assert.Equal("<html>not json</html>", error.Body);
        }
    }
}
