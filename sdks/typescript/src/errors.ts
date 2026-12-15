/**
 * The one error type of the SDK. Every non-2xx answer, and every network error or timeout, rejects with a
 * `RoamifyError`.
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
  override readonly name = 'RoamifyError';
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
    return new RoamifyError(message, { status: response.status, code, body, headers });
  }
}
