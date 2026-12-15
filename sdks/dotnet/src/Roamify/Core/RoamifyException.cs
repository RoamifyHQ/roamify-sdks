// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Collections.Generic;
using System.Text.Json;

namespace Roamify
{
    /// <summary>
    /// Thrown for every non-2xx answer, and for network errors and timeouts (then <see cref="Status"/> is null and
    /// <see cref="Exception.InnerException"/> holds the original error).
    /// </summary>
    public sealed class RoamifyException : Exception
    {
        /// <summary>Creates an exception.</summary>
        public RoamifyException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, innerException)
        {
            Status = status;
            ErrorCode = errorCode;
            Body = body;
            Headers = headers ?? new Dictionary<string, IReadOnlyList<string>>(StringComparer.OrdinalIgnoreCase);
        }

        /// <summary>The HTTP status, or null for a network error or a timeout.</summary>
        public int? Status { get; }

        /// <summary>The API's <c>code</c> (refund endpoints, e.g. <c>REFUND_NOT_ELIGIBLE</c>), or null.</summary>
        public string? ErrorCode { get; }

        /// <summary>
        /// The answer's body: a <see cref="JsonElement"/> when it was JSON (for example with <c>recovery</c> on the
        /// instant order's 400), else the raw text; null for a network error.
        /// </summary>
        public object? Body { get; }

        /// <summary>The response headers (case-insensitive names). Empty for a network error.</summary>
        public IReadOnlyDictionary<string, IReadOnlyList<string>> Headers { get; }

        /// <summary>The body when it was JSON, else null.</summary>
        public JsonElement? BodyJson => Body is JsonElement element ? element : (JsonElement?)null;
    }
}
