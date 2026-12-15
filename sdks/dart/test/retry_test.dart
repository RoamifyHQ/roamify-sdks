import 'package:http/http.dart' as http;
import 'package:roamify/roamify.dart';
import 'package:roamify/src/http.dart';
import 'package:test/test.dart';

import 'helpers.dart';

final orderBody = {
  'items': [
    {'packageId': 'p1', 'quantity': 1}
  ]
};

void main() {
  test('429 then 200 on POST is retried', () async {
    final t = makeClient(maxRetries: 2);
    t.server
      ..respond(429, '{"message":"Rate limited","status":"failed"}')
      ..respond(200, '{"status":"success","data":{"id":"o1"}}');
    final order = await t.roamify.orders.create(orderBody);
    expect(order.data!.id, 'o1');
    expect(t.server.requests, hasLength(2));
    expect(t.server.requests.map((r) => r.method), everyElement('POST'));
    expect(t.server.requests[0].body, t.server.requests[1].body);
    expect(t.delays, [const Duration(milliseconds: 500)]);
  });

  test('503 then 500 then 200 on GET is retried with exponential backoff', () async {
    final t = makeClient(maxRetries: 3);
    t.server
      ..respond(503, '{"error":"down"}')
      ..respond(500, '{"error":"oops"}')
      ..respond(200, '{"status":"success"}');
    await t.roamify.balance.get();
    expect(t.server.requests, hasLength(3));
    expect(t.delays, [const Duration(milliseconds: 500), const Duration(milliseconds: 1000)]);
  });

  for (final status in [500, 502, 503, 504]) {
    test('$status on POST is not retried', () async {
      final t = makeClient(maxRetries: 3);
      t.server
        ..respond(status, '{"error":"down"}')
        ..respond(200, '{}');
      await expectLater(t.roamify.orders.create(orderBody),
          throwsA(isA<RoamifyException>().having((e) => e.status, 'status', status)));
      expect(t.server.requests, hasLength(1));
      expect(t.delays, isEmpty);
    });
  }

  test('503 on PUT is not retried', () async {
    final t = makeClient(maxRetries: 3);
    t.server.respond(503, '{"error":"down"}');
    await expectLater(t.roamify.vouchers.revoke('v1'), throwsA(isA<RoamifyException>()));
    expect(t.server.requests, hasLength(1));
  });

  test('network errors are retried only for GET', () async {
    final t = makeClient(maxRetries: 2);
    t.server
      ..fail(http.ClientException('reset'))
      ..respond(200, '{}')
      ..fail(http.ClientException('reset'));
    await t.roamify.balance.get();
    expect(t.server.requests, hasLength(2));
    await expectLater(
        t.roamify.orders.create(orderBody), throwsA(isA<RoamifyException>().having((e) => e.status, 'status', isNull)));
    expect(t.server.requests, hasLength(3));
  });

  test('Retry-After in seconds is honoured', () async {
    final t = makeClient(maxRetries: 1);
    t.server
      ..respond(429, '{}', headers: {'retry-after': '3'})
      ..respond(200, '{}');
    await t.roamify.orders.create(orderBody);
    expect(t.delays, [const Duration(seconds: 3)]);
  });

  test('Retry-After as an HTTP date, and the 30 s cap', () async {
    final t = makeClient(maxRetries: 2);
    t.server
      ..respond(503, '{}', headers: {'retry-after': 'Sun, 06 Nov 1994 08:49:37 GMT'})
      ..respond(429, '{}', headers: {'retry-after': '120'})
      ..respond(200, '{}');
    await t.roamify.balance.get();
    expect(t.delays, [Duration.zero, const Duration(seconds: 30)]);

    final now = DateTime.utc(2026, 12, 15, 8, 0, 0);
    expect(RoamifyHttp.retryAfter('Tue, 15 Dec 2026 08:00:10 GMT', now: now), const Duration(seconds: 10));
    expect(RoamifyHttp.retryAfter('Tue, 15 Dec 2026 09:00:00 GMT', now: now), const Duration(seconds: 30));
    expect(RoamifyHttp.retryAfter('soon'), isNull);
    expect(RoamifyHttp.retryAfter(null), isNull);
  });

  test('maxRetries 0 means one attempt', () async {
    final t = makeClient(maxRetries: 0);
    t.server
      ..respond(429, '{"message":"slow down","status":"failed"}')
      ..respond(200, '{}');
    await expectLater(t.roamify.balance.get(), throwsA(isA<RoamifyException>().having((e) => e.status, 'status', 429)));
    expect(t.server.requests, hasLength(1));
    expect(t.delays, isEmpty);
  });

  test('gives up after maxRetries', () async {
    final t = makeClient(maxRetries: 2);
    t.server
      ..respond(503, '{}')
      ..respond(503, '{}')
      ..respond(503, '{}');
    await expectLater(t.roamify.balance.get(), throwsA(isA<RoamifyException>().having((e) => e.status, 'status', 503)));
    expect(t.server.requests, hasLength(3));
    expect(t.delays, hasLength(2));
  });

  test('backoff is exponential with full jitter and capped at 30 s', () {
    final t = makeClient();
    final transport = t.roamify.transport;
    expect(transport.backoff(0), const Duration(milliseconds: 500));
    expect(transport.backoff(3), const Duration(milliseconds: 4000));
    expect(transport.backoff(10), const Duration(seconds: 30));
    transport.jitter = () => 0.5;
    expect(transport.backoff(2), const Duration(milliseconds: 1000));
  });
}
