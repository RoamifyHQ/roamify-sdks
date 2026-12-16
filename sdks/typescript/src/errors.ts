/**
 * The base error type of the SDK. Every non-2xx answer, and every network error or timeout, rejects with a
 * `RoamifyError`. The error actually thrown is one of the named subclasses below when one fits the status
 * (`NotFoundError`, `RateLimitError`, `APIConnectionError`, ...), so a single case can be caught with
 * `instanceof` without reading `status`; every one of them is still a `RoamifyError` with the same fields.
 *
 * - `status`: the HTTP status, or `null` when no answer arrived (network error, timeout; `cause` holds the
 *   original error).
 * - `message`: the API's `message`, else its `error`, else the HTTP reason.
 * - `code`: the API's machine-readable `code` when it sends one (the refund endpoints do, for example
 *   `REFUND_NOT_ELIGIBLE`), else `null`.
 * - `body`: the parsed JSON error body, or the raw text when it is not JSON. The instant order's `400` carries
 *   `recovery` here.
 * - `headers`: the response headers (lower-case names), or `null`.
 */
export class RoamifyError extends Error {
  override readonly name: string = 'RoamifyError';
  readonly status: number | null;
  readonly code: string | null;
  readonly body: unknown;
  readonly headers: Record<string, string> | null;

  constructor(
    message: string,
    init: {
      status?: number | null;
      code?: string | null;
      body?: unknown;
      headers?: Record<string, string> | null;
      cause?: unknown;
    } = {},
  ) {
    super(message, init.cause !== undefined ? { cause: init.cause } : undefined);
    this.status = init.status ?? null;
    this.code = init.code ?? null;
    this.body = init.body ?? null;
    this.headers = init.headers ?? null;
    Object.setPrototypeOf(this, new.target.prototype);
  }

  /** Builds the error for an HTTP answer that is not 2xx. Reads (and consumes) the response body. */
  static async fromResponse(response: Response): Promise<RoamifyError> {
    let text = '';
    try {
      text = await response.text();
    } catch {
      // body already consumed or unreadable: keep it empty
    }
    let body: unknown = text === '' ? null : text;
    if (text !== '') {
      try {
        body = JSON.parse(text);
      } catch {
        // not JSON: keep the raw text
      }
    }
    const headers: Record<string, string> = {};
    response.headers.forEach((value, key) => {
      headers[key.toLowerCase()] = value;
    });
    let message: string | undefined;
    let code: string | null = null;
    if (body !== null && typeof body === 'object' && !Array.isArray(body)) {
      const b = body as Record<string, unknown>;
      if (typeof b.message === 'string' && b.message !== '') message = b.message;
      else if (typeof b.error === 'string' && b.error !== '') message = b.error;
      if (typeof b.code === 'string') code = b.code;
    }
    if (message === undefined) {
      message = response.statusText || `HTTP ${response.status}`;
    }
    const ErrorClass = errorClassFor(response.status, code, message);
    return new ErrorClass(message, { status: response.status, code, body, headers });
  }
}

/** `400`. */
export class BadRequestError extends RoamifyError {
  override readonly name: string = 'BadRequestError';
}

/** `401`, and a `404` that means an unknown access token (`code` `API_KEY_NOT_FOUND` or "API key not found"). */
export class AuthenticationError extends RoamifyError {
  override readonly name: string = 'AuthenticationError';
}

/** `403`. */
export class PermissionDeniedError extends RoamifyError {
  override readonly name: string = 'PermissionDeniedError';
}

/** Any other `404`. */
export class NotFoundError extends RoamifyError {
  override readonly name: string = 'NotFoundError';
}

/** `409`. */
export class ConflictError extends RoamifyError {
  override readonly name: string = 'ConflictError';
}

/** `422`. */
export class UnprocessableEntityError extends RoamifyError {
  override readonly name: string = 'UnprocessableEntityError';
}

/** `429`. */
export class RateLimitError extends RoamifyError {
  override readonly name: string = 'RateLimitError';
}

/** `500` and above. */
export class InternalServerError extends RoamifyError {
  override readonly name: string = 'InternalServerError';
}

/** No answer arrived (network error). `status` is `null`; `cause` holds the original error. */
export class APIConnectionError extends RoamifyError {
  override readonly name: string = 'APIConnectionError';
}

/** The request timed out. Also an `APIConnectionError`. */
export class APITimeoutError extends APIConnectionError {
  override readonly name: string = 'APITimeoutError';
}

type RoamifyErrorClass = new (message: string, init?: ConstructorParameters<typeof RoamifyError>[1]) => RoamifyError;

/** The class of the error for an HTTP answer with this status (the base class when no named error fits). */
function errorClassFor(status: number, code: string | null, message: string): RoamifyErrorClass {
  switch (status) {
    case 400:
      return BadRequestError;
    case 401:
      return AuthenticationError;
    case 403:
      return PermissionDeniedError;
    case 404:
      return code === 'API_KEY_NOT_FOUND' || message.toLowerCase().includes('api key not found')
        ? AuthenticationError
        : NotFoundError;
    case 409:
      return ConflictError;
    case 422:
      return UnprocessableEntityError;
    case 429:
      return RateLimitError;
    default:
      return status >= 500 ? InternalServerError : RoamifyError;
  }
}
