// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Collections.Generic;

namespace Roamify
{
    /// <summary>The API answered <c>400</c> (for example a validation error, or an instant order that needs a travel date).</summary>
    public class BadRequestException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public BadRequestException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>
    /// The access token was rejected: a <c>401</c>, or a <c>404</c> whose <c>code</c> is <c>API_KEY_NOT_FOUND</c> or whose
    /// message says "API key not found" (the API's answer to an unknown token).
    /// </summary>
    public class AuthenticationException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public AuthenticationException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>The API answered <c>403</c>.</summary>
    public class PermissionDeniedException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public PermissionDeniedException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>The API answered <c>404</c> (other than "API key not found", which is <see cref="AuthenticationException"/>).</summary>
    public class NotFoundException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public NotFoundException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>The API answered <c>409</c> (for example a repeated <c>referenceId</c>).</summary>
    public class ConflictException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public ConflictException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>The API answered <c>422</c> (for example <c>REFUND_NOT_ELIGIBLE</c>).</summary>
    public class UnprocessableEntityException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public UnprocessableEntityException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>The API answered <c>429</c>: too many requests. <see cref="RoamifyException.Headers"/> may hold <c>Retry-After</c>.</summary>
    public class RateLimitException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public RateLimitException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>The API answered <c>500</c> or above.</summary>
    public class InternalServerException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public InternalServerException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>
    /// No answer arrived (a network error). <see cref="RoamifyException.Status"/> is null and
    /// <see cref="Exception.InnerException"/> holds the original error.
    /// </summary>
    public class ApiConnectionException : RoamifyException
    {
        /// <summary>Creates an exception.</summary>
        public ApiConnectionException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }

    /// <summary>
    /// The request timed out (<see cref="RoamifyOptions.Timeout"/> or the per-call timeout). A cancellation through the
    /// caller's own <see cref="System.Threading.CancellationToken"/> is not a timeout and still throws
    /// <see cref="OperationCanceledException"/>.
    /// </summary>
    public class ApiTimeoutException : ApiConnectionException
    {
        /// <summary>Creates an exception.</summary>
        public ApiTimeoutException(
            string message,
            int? status = null,
            string? errorCode = null,
            object? body = null,
            IReadOnlyDictionary<string, IReadOnlyList<string>>? headers = null,
            Exception? innerException = null)
            : base(message, status, errorCode, body, headers, innerException)
        {
        }
    }
}
