import { Roamify, type ClientOptions } from '../src/index.js';

export interface RecordedCall {
  url: string;
  method: string;
  headers: Record<string, string>;
  body: string | null;
}

type Reply = Response | Error | ((call: RecordedCall) => Response | Error);

/** A fake `fetch`: records every call and answers from a queue (the last reply repeats). */
export function fakeFetch(...replies: Reply[]) {
  const calls: RecordedCall[] = [];
  const queue = [...replies];
  const fn = async (input: RequestInfo | URL, init: RequestInit = {}): Promise<Response> => {
    const headers: Record<string, string> = {};
    new Headers(init.headers).forEach((v, k) => {
      headers[k] = v;
    });
    const call: RecordedCall = {
      url: String(input),
      method: (init.method ?? 'GET').toUpperCase(),
      headers,
      body: typeof init.body === 'string' ? init.body : null,
    };
    calls.push(call);
    let reply = queue.length > 1 ? queue.shift()! : queue[0] ?? json(200, { status: 'success' });
    if (typeof reply === 'function') reply = reply(call);
    if (reply instanceof Error) throw reply;
    return reply.clone();
  };
  return { fetch: fn as typeof fetch, calls };
}

export function json(status: number, body: unknown, headers: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { 'content-type': 'application/json', ...headers },
  });
}

export function client(f: typeof fetch, options: ClientOptions = {}): Roamify {
  return new Roamify({ apiKey: 'test_key', fetch: f, ...options });
}
