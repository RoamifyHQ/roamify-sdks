import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:roamify/roamify.dart';
import 'package:roamify/src/exception.dart' show roamifyExceptionFor;
import 'package:test/test.dart';

import 'helpers.dart';

class _Row {
  const _Row(this.status, this.body, this.type, this.name);
  final int status;
  final String body;
  final Type type;
  final String name;
}

const _rows = [
  _Row(400, '{"error":"\\"packageId\\" is required"}', BadRequestException, '400'),
  _Row(401, '{"message":"Unauthorized","status":"failed"}', AuthenticationException, '401'),
  _Row(403, '{"message":"Forbidden","status":"failed"}', PermissionDeniedException, '403'),
  _Row(404, '{"message":"Order not found","status":"failed"}', NotFoundException, '404 other'),
  _Row(404, '{"message":"API key not found","status":"failed"}', AuthenticationException, '404 API key not found'),
  _Row(404, '{"message":"Invalid: API KEY NOT FOUND here","status":"failed"}', AuthenticationException,
      '404 api key not found, any case'),
  _Row(404, '{"message":"Unknown token","status":"failed","code":"API_KEY_NOT_FOUND"}', AuthenticationException,
      '404 code API_KEY_NOT_FOUND'),
  _Row(404, '{"message":"Not found","status":"failed","code":"ORDER_NOT_FOUND"}', NotFoundException, '404 other code'),
  _Row(409, '{"message":"referenceId already used","status":"failed"}', ConflictException, '409'),
  _Row(422, '{"message":"The eSIM cannot be refunded","status":"failed","code":"REFUND_NOT_ELIGIBLE"}',
      UnprocessableEntityException, '422'),
  _Row(429, '{"message":"slow down","status":"failed"}', RateLimitException, '429'),
  _Row(500, '{"error":"boom"}', InternalServerException, '500'),
  _Row(502, 'upstream down', InternalServerException, '502'),
  _Row(503, '{}', InternalServerException, '503'),
  _Row(599, '{}', InternalServerException, '599'),
  _Row(418, '{"message":"I\'m a teapot","status":"failed"}', RoamifyException, '418 unlisted'),
  _Row(402, '{}', RoamifyException, '402 unlisted'),
  _Row(405, '{}', RoamifyException, '405 unlisted'),
];

Future<Object> _caught(Future<Object?> call) =>
    call.then<Object>((_) => fail('expected an exception'), onError: (Object e) => e);

void main() {
  group('named errors by status', () {
    for (final row in _rows) {
      test('${row.name} -> ${row.type}', () async {
        final t = makeClient();
        t.server.respond(row.status, row.body, headers: {
          'x-request-id': 'req-9',
          if (!row.body.startsWith('{')) 'content-type': 'text/plain',
        });
        final error = await _caught(t.roamify.balance.get());
        expect(error.runtimeType, row.type);
        expect(error, isA<RoamifyException>());
        final e = error as RoamifyException;
        expect(e.status, row.status);
        expect(e.headers['x-request-id'], 'req-9');
        expect(e.body, isNotNull);
        expect(e.message, isNotEmpty);
      });
    }
  });

  test('a named exception keeps every base field', () async {
    final t = makeClient();
    t.server.respond(422,
        '{"message":"The eSIM cannot be refunded","status":"failed","code":"REFUND_NOT_ELIGIBLE","reasons":[{"code":"DATA_USED"}]}');
    await expectLater(
      t.roamify.refunds.create({'productType': 'esim', 'iccid': '8940', 'reason': 'OTHER'}),
      throwsA(isA<UnprocessableEntityException>()
          .having((e) => e.status, 'status', 422)
          .having((e) => e.code, 'code', 'REFUND_NOT_ELIGIBLE')
          .having((e) => e.message, 'message', 'The eSIM cannot be refunded')
          .having((e) => (e.body as Map)['reasons'][0]['code'], 'reasons', 'DATA_USED')),
    );
  });

  test('one case can be caught by name', () async {
    final t = makeClient();
    t.server.respond(404, '{"message":"Order not found","status":"failed"}');
    String? caught;
    try {
      await t.roamify.orders.get(referenceId: 'nope');
    } on RateLimitException {
      caught = 'rate';
    } on NotFoundException catch (e) {
      caught = 'notfound:${e.status}';
    }
    expect(caught, 'notfound:404');
  });

  test('toString names the class', () {
    expect(roamifyExceptionFor('Order not found', status: 404).toString(),
        'NotFoundException: Order not found (status 404)');
    expect(roamifyExceptionFor('teapot', status: 418, code: 'X').toString(),
        'RoamifyException: teapot (status 418, code X)');
  });

  group('every named exception is the base', () {
    final cause = StateError('cause');
    final makers = <String, RoamifyException Function()>{
      'BadRequestException': () =>
          BadRequestException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'AuthenticationException': () =>
          AuthenticationException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'PermissionDeniedException': () =>
          PermissionDeniedException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'NotFoundException': () =>
          NotFoundException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'ConflictException': () =>
          ConflictException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'UnprocessableEntityException': () =>
          UnprocessableEntityException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'RateLimitException': () =>
          RateLimitException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'InternalServerException': () =>
          InternalServerException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'ApiConnectionException': () =>
          ApiConnectionException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
      'ApiTimeoutException': () =>
          ApiTimeoutException('m', status: 404, code: 'C', body: 'b', headers: {'x-a': '1'}, cause: cause),
    };
    makers.forEach((name, make) {
      test(name, () {
        final e = make();
        expect(e, isA<RoamifyException>());
        expect(e, isA<Exception>());
        expect(e.runtimeType.toString(), name);
        expect(e.message, 'm');
        expect(e.status, 404);
        expect(e.code, 'C');
        expect(e.body, 'b');
        expect(e.headers, {'x-a': '1'});
        expect(e.cause, same(cause));
      });
    });

    test('a timeout is a connection error', () {
      expect(ApiTimeoutException('m'), isA<ApiConnectionException>());
      expect(ApiTimeoutException('m').headers, isEmpty);
    });
  });

  group('factory', () {
    test('picks by status', () {
      expect(roamifyExceptionFor('m').runtimeType, ApiConnectionException);
      expect(roamifyExceptionFor('m', status: 0).runtimeType, ApiConnectionException);
      expect(roamifyExceptionFor('m', timedOut: true).runtimeType, ApiTimeoutException);
      expect(roamifyExceptionFor('m', status: 0, timedOut: true).runtimeType, ApiTimeoutException);
      expect(roamifyExceptionFor('m', status: 200).runtimeType, RoamifyException);
      expect(roamifyExceptionFor('m', status: 301).runtimeType, RoamifyException);
      expect(roamifyExceptionFor('m', status: 499).runtimeType, RoamifyException);
      expect(roamifyExceptionFor('m', status: 500).runtimeType, InternalServerException);
    });

    test('404 "API key not found" is an authentication error', () {
      expect(roamifyExceptionFor('API key not found', status: 404).runtimeType, AuthenticationException);
      expect(roamifyExceptionFor('api key not found', status: 404).runtimeType, AuthenticationException);
      expect(roamifyExceptionFor('Not found', status: 404, code: 'API_KEY_NOT_FOUND').runtimeType,
          AuthenticationException);
      expect(roamifyExceptionFor('API key', status: 404).runtimeType, NotFoundException);
      expect(roamifyExceptionFor('Not found', status: 404, code: 'OTHER').runtimeType, NotFoundException);
    });
  });

  group('no answer', () {
    test('network error -> ApiConnectionException', () async {
      final t = makeClient();
      final cause = http.ClientException('connection refused');
      t.server.fail(cause);
      await expectLater(
        t.roamify.balance.get(),
        throwsA(isA<ApiConnectionException>()
            .having((e) => e.runtimeType, 'runtimeType', ApiConnectionException)
            .having((e) => e.status, 'status', isNull)
            .having((e) => e.cause, 'cause', same(cause))),
      );
    });

    test('socket error -> ApiConnectionException', () async {
      final t = makeClient();
      t.server.fail(const SocketException('connection reset'));
      await expectLater(
        t.roamify.orders.create({'items': []}),
        throwsA(isA<ApiConnectionException>().having((e) => e.runtimeType, 'runtimeType', ApiConnectionException)),
      );
    });

    test('client timeout -> ApiTimeoutException (and ApiConnectionException)', () async {
      final t = makeClient(timeout: const Duration(milliseconds: 50));
      final never = Completer<http.Response>();
      t.server.answer((_) => never.future);
      await expectLater(
        t.roamify.balance.get(),
        throwsA(isA<ApiTimeoutException>()
            .having((e) => e, 'connection', isA<ApiConnectionException>())
            .having((e) => e, 'base', isA<RoamifyException>())
            .having((e) => e.status, 'status', isNull)
            .having((e) => e.message, 'message', contains('timed out'))
            .having((e) => e.cause, 'cause', isA<TimeoutException>())),
      );
    });

    test('per-call timeout -> ApiTimeoutException', () async {
      final t = makeClient();
      final never = Completer<http.Response>();
      t.server.answer((_) => never.future);
      await expectLater(
        t.roamify.balance.get(timeout: const Duration(milliseconds: 50)),
        throwsA(isA<ApiTimeoutException>()),
      );
    });

    test('a retried 429 still ends as RateLimitException', () async {
      final t = makeClient(maxRetries: 1);
      t.server
        ..respond(429, '{"message":"slow down","status":"failed"}')
        ..respond(429, '{"message":"slow down","status":"failed"}');
      await expectLater(t.roamify.balance.get(), throwsA(isA<RateLimitException>()));
      expect(t.server.requests, hasLength(2));
    });

    test('an undecodable success answer is the base exception', () async {
      final t = makeClient();
      t.server.respond(200, '<html>not json</html>', headers: {'content-type': 'text/html'});
      final error = await _caught(t.roamify.balance.get());
      expect(error.runtimeType, RoamifyException);
      expect((error as RoamifyException).status, 200);
    });
  });
}
