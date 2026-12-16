/**
 * The HTTP layer under the generated API classes: per-attempt timeout, opt-in retries, and buffering of the
 * answer. It is plugged into the generated `Configuration` as `fetchApi`.
 */

/** Statuses retried for `GET` only (never for `POST`/`PUT`: they could create a second order). */
const RETRY_GET_STATUSES = new Set([500, 502, 503, 504]);
const BASE_DELAY_MS = 500;
const MAX_DELAY_MS = 30_000;

export interface TransportOptions {
  fetch: typeof fetch;
  maxRetries: number;
  timeout: number;
  signal?: AbortSignal;
}

/** Full-jitter exponential backoff: a random delay in [0, min(30 s, 500 ms * 2^attempt)). */
export function backoffDelay(attempt: number, random: () => number = Math.random): number {
  return Math.floor(random() * Math.min(MAX_DELAY_MS, BASE_DELAY_MS * 2 ** attempt));
}

/** Parses `Retry-After` (seconds or an HTTP date) into milliseconds, capped at 30 s; `null` when absent/invalid. */
export function parseRetryAfter(value: string | null | undefined, now: number = Date.now()): number | null {
  if (value == null) return null;
  const v = value.trim();
  if (v === '') return null;
  if (/^\d+(\.\d+)?$/.test(v)) return Math.min(MAX_DELAY_MS, Math.round(Number(v) * 1000));
  const date = Date.parse(v);
  if (Number.isNaN(date)) return null;
  return Math.min(MAX_DELAY_MS, Math.max(0, date - now));
}

const sleep = (ms: number) => new Promise<void>((resolve) => setTimeout(resolve, ms));

function shouldRetryStatus(method: string, status: number): boolean {
  if (status === 429) return true; // rejected before the endpoint runs: safe for every method
  return method === 'GET' && RETRY_GET_STATUSES.has(status);
}

/** @internal The attempt ran out of time; the client turns it into an `APITimeoutError`. */
export class TimeoutError extends Error {
  override readonly name = 'TimeoutError';
}

/** One attempt with its own timeout; the body is read inside the timeout and the answer is buffered. */
async function attempt(url: string, init: RequestInit, opts: TransportOptions): Promise<Response> {
  const controller = new AbortController();
  let timedOut = false;
  const timer = setTimeout(() => {
    timedOut = true;
    controller.abort();
  }, opts.timeout);
  const onAbort = () => controller.abort();
  if (opts.signal) {
    if (opts.signal.aborted) controller.abort();
    else opts.signal.addEventListener('abort', onAbort, { once: true });
  }
  try {
    const res = await opts.fetch(url, { ...init, signal: controller.signal });
    const buf = await res.arrayBuffer();
    const nullBody = buf.byteLength === 0 || [101, 204, 205, 304].includes(res.status);
    return new Response(nullBody ? null : buf, {
      status: res.status,
      statusText: res.statusText,
      headers: res.headers,
    });
  } catch (err) {
    if (timedOut) throw new TimeoutError(`Request timed out after ${opts.timeout} ms`, { cause: err });
    throw err;
  } finally {
    clearTimeout(timer);
    opts.signal?.removeEventListener('abort', onAbort);
  }
}

/** Sends a request with the retry policy of the Roamify SDKs. Throws on network errors (after retries). */
export async function send(url: string, init: RequestInit, opts: TransportOptions): Promise<Response> {
  const method = (init.method ?? 'GET').toUpperCase();
  for (let n = 0; ; n++) {
    const canRetry = n < opts.maxRetries;
    let res: Response;
    try {
      res = await attempt(url, init, opts);
    } catch (err) {
      // Never retry a POST/PUT after a network error: the API may have acted on it.
      if (canRetry && method === 'GET' && !opts.signal?.aborted) {
        await sleep(backoffDelay(n));
        continue;
      }
      throw err;
    }
    if (canRetry && shouldRetryStatus(method, res.status)) {
      await sleep(parseRetryAfter(res.headers.get('retry-after')) ?? backoffDelay(n));
      continue;
    }
    return res;
  }
}
