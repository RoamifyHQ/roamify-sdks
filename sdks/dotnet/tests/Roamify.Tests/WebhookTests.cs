using System.Text;
using Xunit;

namespace Roamify.Tests;

public class WebhookTests
{
    private const string Secret = "whsec_test";
    private const string Body = "{\"event\":\"esim.status\",\"iccid\":\"8988000000000000001\"}";
    private const string Signature = "5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973";

    [Fact]
    public void HeaderName() => Assert.Equal("X-Roamify-Signature", Webhooks.SignatureHeader);

    [Fact]
    public void SharedVectorMatches()
    {
        Assert.True(Webhooks.VerifySignature(Body, Signature, Secret));
        Assert.True(Webhooks.VerifySignature(Encoding.UTF8.GetBytes(Body), Signature, Secret));
    }

    [Fact]
    public void UppercaseHexAndWhitespaceMatch() => Assert.True(Webhooks.VerifySignature(Body, "  " + Signature.ToUpperInvariant() + "\n", Secret));

    [Fact]
    public void MismatchFails()
    {
        Assert.False(Webhooks.VerifySignature(Body, Signature.Replace('5', '6'), Secret));
        Assert.False(Webhooks.VerifySignature(Body, Signature, "whsec_other"));
        Assert.False(Webhooks.VerifySignature(Body, "not-hex", Secret));
        Assert.False(Webhooks.VerifySignature(Body, Signature.Substring(2), Secret));
    }

    [Fact]
    public void OneByteBodyChangeFails() => Assert.False(Webhooks.VerifySignature(Body.Replace("001", "002"), Signature, Secret));

    [Theory]
    [InlineData(null, Secret)]
    [InlineData("", Secret)]
    [InlineData(Signature, null)]
    [InlineData(Signature, "")]
    public void EmptySignatureOrSecretFails(string? signature, string? secret) => Assert.False(Webhooks.VerifySignature(Body, signature, secret));
}
