// Every entry of spec/names.json must exist on the client and call the method and path of its operationId in
// spec/openapi.json. A new operation in the spec fails this test until the client has its method.
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { Roamify } from '../src/index.js';
import { client, fakeFetch, json } from './helpers.js';

const specDir = new URL('../../../spec/', import.meta.url);
const names = JSON.parse(readFileSync(new URL('names.json', specDir), 'utf8')).resources as Record<
  string,
  Record<string, string>
>;
const spec = JSON.parse(readFileSync(new URL('openapi.json', specDir), 'utf8'));

interface Param {
  name: string;
  in: string;
  schema?: { type?: string; $ref?: string };
}
interface Op {
  method: string;
  path: string;
  parameters: Param[];
  hasBody: boolean;
}
const ops = new Map<string, Op>();
for (const [path, item] of Object.entries<Record<string, any>>(spec.paths)) {
  for (const [method, op] of Object.entries<any>(item)) {
    if (!['get', 'post', 'put', 'patch', 'delete'].includes(method)) continue;
    ops.set(op.operationId, {
      method: method.toUpperCase(),
      path,
      parameters: op.parameters ?? [],
      hasBody: op.requestBody !== undefined,
    });
  }
}

const PATH_VALUE = 'id with space/slash?';
const STRING_VALUE = 'a b&c=d';

function sample(p: Param): string | number | boolean {
  switch (p.schema?.type) {
    case 'integer':
      return 7;
    case 'number':
      return 1.5;
    case 'boolean':
      return true;
    default:
      return STRING_VALUE;
  }
}

const cases = Object.entries(names).flatMap(([resource, methods]) =>
  Object.entries(methods).map(([method, operationId]) => ({ resource, method, operationId })),
);

describe('routes', () => {
  it('covers all 42 operations of the spec, each once', () => {
    expect(cases.length).toBe(ops.size);
    expect(new Set(cases.map((c) => c.operationId))).toEqual(new Set(ops.keys()));
  });

  it('has exactly the resources and methods of names.json', () => {
    const c = client(fakeFetch().fetch);
    for (const [resource, methods] of Object.entries(names)) {
      const obj = (c as unknown as Record<string, object>)[resource];
      expect(obj, resource).toBeTypeOf('object');
      const own = Object.getOwnPropertyNames(Object.getPrototypeOf(obj)).filter((n) => n !== 'constructor');
      expect(own.sort(), resource).toEqual(Object.keys(methods).sort());
    }
    const resources = Object.keys(c).filter((k) => typeof (c as any)[k] === 'object' && (c as any)[k] !== null);
    expect(resources.sort()).toEqual(Object.keys(names).sort());
  });

  it.each(cases)('$resource.$method -> $operationId', async ({ resource, method, operationId }) => {
    const op = ops.get(operationId);
    expect(op, `operationId ${operationId} is not in openapi.json`).toBeDefined();
    const f = fakeFetch(json(200, { status: 'success', data: {} }));
    const c: Roamify = client(f.fetch, { baseUrl: 'http://fake.test' });
    const fn = (c as any)[resource]?.[method];
    expect(fn, `${resource}.${method} is missing`).toBeTypeOf('function');

    const args: unknown[] = [];
    const pathParams = op!.parameters.filter((p) => p.in === 'path');
    const queryParams = op!.parameters.filter((p) => p.in === 'query');
    for (const _ of pathParams) args.push(PATH_VALUE);
    const query: Record<string, unknown> = {};
    for (const p of queryParams) query[p.name] = sample(p);
    if (queryParams.length) args.push(query);
    const body = { probe: 'body', n: 1 };
    if (op!.hasBody) args.push(body);

    await fn.apply((c as any)[resource], args);

    expect(f.calls).toHaveLength(1);
    const call = f.calls[0];
    expect(call.method).toBe(op!.method);
    const url = new URL(call.url);
    let expectedPath = op!.path;
    for (const p of pathParams) expectedPath = expectedPath.replace(`{${p.name}}`, encodeURIComponent(PATH_VALUE));
    expect(url.origin).toBe('http://fake.test');
    expect(url.pathname).toBe(expectedPath);
    const got = Object.fromEntries(url.searchParams.entries());
    const want = Object.fromEntries(Object.entries(query).map(([k, v]) => [k, String(v)]));
    expect(got).toEqual(want);
    if (queryParams.some((p) => (p.schema?.type ?? 'string') === 'string' || p.schema?.$ref)) {
      // the raw query is percent-encoded, not form-encoded
      expect(call.url).toContain('=a%20b%26c%3Dd');
    }
    if (pathParams.length) expect(call.url).toContain('id%20with%20space%2Fslash%3F');
    if (op!.hasBody) expect(JSON.parse(call.body!)).toEqual(body);
    else expect(call.body).toBeNull();
  });
});
