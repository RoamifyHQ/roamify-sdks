// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Security.Cryptography;
using System.Text;

namespace Roamify
{
    /// <summary>Verifies the signature Roamify sends with each webhook.</summary>
    public static class Webhooks
    {
        /// <summary>The header that carries the signature: <c>X-Roamify-Signature</c>.</summary>
        public const string SignatureHeader = "X-Roamify-Signature";

        /// <summary>
        /// Checks <paramref name="signature"/> (hex HMAC-SHA256 of the raw request body with the webhook secret),
        /// in constant time. Pass the body exactly as received, before any JSON parsing.
        /// </summary>
        /// <returns>True when the signature matches; false when it does not, or when the signature or secret is empty.</returns>
        public static bool VerifySignature(string rawBody, string? signature, string? secret)
            => VerifySignature(Encoding.UTF8.GetBytes(rawBody ?? string.Empty), signature, secret);

        /// <inheritdoc cref="VerifySignature(string, string?, string?)"/>
        public static bool VerifySignature(byte[] rawBody, string? signature, string? secret)
        {
            if (rawBody is null || string.IsNullOrWhiteSpace(signature) || string.IsNullOrEmpty(secret))
            {
                return false;
            }

            byte[] given;
            try
            {
                given = Convert.FromHexString(signature!.Trim());
            }
            catch (FormatException)
            {
                return false;
            }

            using var hmac = new HMACSHA256(Encoding.UTF8.GetBytes(secret!));
            byte[] expected = hmac.ComputeHash(rawBody);
            return CryptographicOperations.FixedTimeEquals(expected, given);
        }
    }
}
