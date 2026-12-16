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
    /// <remarks>
    /// The exception actually thrown is a subclass chosen by status (for example <see cref="NotFoundException"/> or
    /// <see cref="RateLimitException"/>), so one case can be caught without reading <see cref="Status"/>. A status with
    /// no named subclass throws <see cref="RoamifyException"/> itself.
    /// </remarks>
    public class RoamifyException : Exception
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

        /// <summary>
        /// Creates the exception for an answer, a network error or a timeout, picking the named subclass by status:
        /// null/0 is a network error (<see cref="ApiTimeoutException"/> when <paramref name="timedOut"/>, else
        /// <see cref="ApiConnectionException"/>); a status with no named subclass gives the base type.
        /// </summary>
        internal static RoamifyException Create(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null,
            bool timedOut = false)
        {
            if (status == null || status == 0)
            {
                return timedOut
                    ? new ApiTimeoutException(message, status, errorCode, body, headers, innerException)
                    : new ApiConnectionException(message, status, errorCode, body, headers, innerException);
            }

            switch (status.Value)
            {
                case 400:
                    return new BadRequestException(message, status, errorCode, body, headers, innerException);
                case 401:
                    return new AuthenticationException(message, status, errorCode, body, headers, innerException);
                case 403:
                    return new PermissionDeniedException(message, status, errorCode, body, headers, innerException);
                case 404:
                    return IsApiKeyNotFound(message, errorCode)
                        ? new AuthenticationException(message, status, errorCode, body, headers, innerException)
                        : new NotFoundException(message, status, errorCode, body, headers, innerException);
                case 409:
                    return new ConflictException(message, status, errorCode, body, headers, innerException);
                case 422:
                    return new UnprocessableEntityException(message, status, errorCode, body, headers, innerException);
                case 429:
                    return new RateLimitException(message, status, errorCode, body, headers, innerException);
            }

            return status.Value >= 500
                ? new InternalServerException(message, status, errorCode, body, headers, innerException)
                : new RoamifyException(message, status, errorCode, body, headers, innerException);
        }

        /// <summary>An unknown access token answers 404 "API key not found": that is an authentication failure.</summary>
        private static bool IsApiKeyNotFound(string? message, string? errorCode)
            => string.Equals(errorCode, "API_KEY_NOT_FOUND", StringComparison.Ordinal)
                || (message != null && message.IndexOf("api key not found", StringComparison.OrdinalIgnoreCase) >= 0);
    }
}
