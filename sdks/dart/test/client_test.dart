import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:roamify/roamify.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  tearDown(() => Roamify.environmentOverride = null);

  group('environments', () {
    Future<Uri> firstUrl(Roamify roamify, FakeServer server) async {
      await roamify.balance.get();
      return server.requests.single.url;
    }

    test('production is the default', () async {
      final server = FakeServer()..respond(200, '{}');
      final roamify = Roamify(testKey, httpClient: server.client);
      expect(roamify.environment, RoamifyEnvironment.production);
      expect(roamify.baseUrl, 'https://api.getroamify.com');
      expect((await firstUrl(roamify, server)).toString(), 'https://api.getroamify.com/api/balance');
    });

    test('development', () async {
      final server = FakeServer()..respond(200, '{}');
      final roamify = Roamify(testKey, environment: RoamifyEnvironment.development, httpClient: server.client);
      expect(roamify.baseUrl, 'https://api-dev.getroamify.com');
      expect((await firstUrl(roamify, server)).toString(), 'https://api-dev.getroamify.com/api/balance');
    });

    test('baseUrl wins over the environment', () async {
      final server = FakeServer()..respond(200, '{}');
      final roamify = Roamify(testKey,
          environment: RoamifyEnvironment.development, baseUrl: 'http://localhost:4010/', httpClient: server.client);
      expect(roamify.baseUrl, 'http://localhost:4010');
      expect((await firstUrl(roamify, server)).toString(), 'http://localhost:4010/api/balance');
    });

    test('unknown environment is rejected', () {
      expect(RoamifyEnvironment.parse('development'), RoamifyEnvironment.development);
      expect(RoamifyEnvironment.parse('Production'), RoamifyEnvironment.production);
      expect(() => RoamifyEnvironment.parse('staging'), throwsArgumentError);
    });

    test('invalid baseUrl is rejected', () {
      expect(() => Roamify(testKey, baseUrl: 'not a url'), throwsArgumentError);
    });
  });

  group('api key', () {
    test('missing key fails clearly', () {
      Roamify.environmentOverride = () => {};
      expect(() => Roamify(null),
          throwsA(isA<ArgumentError>().having((e) => e.message.toString(), 'message', contains('ROAMIFY_API_KEY'))));
      expect(() => Roamify(''), throwsArgumentError);
    });

    test('defaults to ROAMIFY_API_KEY', () async {
      Roamify.environmentOverride = () => {'ROAMIFY_API_KEY': 'from_env'};
      final server = FakeServer()..respond(200, '{}');
      await Roamify(null, httpClient: server.client).balance.get();
      expect(server.requests.single.headers['Authorization'], 'Bearer from_env');
    });
  });

  test('sends bearer auth and User-Agent, also on public endpoints', () async {
    final t = makeClient();
    t.server
      ..respond(200, '{}')
      ..respond(200, '{"status":"success","data":"2026-12-15T00:00:00.000Z"}');
    await t.roamify.balance.get();
    await t.roamify.health.check();
    for (final request in t.server.requests) {
      expect(request.headers['Authorization'], 'Bearer $testKey');
      expect(request.headers['User-Agent'], 'roamify-dart/0.1.0');
      expect(request.headers['Accept'], 'application/json');
    }
  });

  test('a generated model body leaves unset fields out', () async {
    final t = makeClient();
    t.server.respond(200, '{"status":"success","data":{"id":"o1"}}');
    await t.roamify.orders.create(CreateEsimOrderRequest(
      items: [OrderItemInput(packageId: 'esim-japan-7days-1gb', quantity: 1)],
    ));
    final request = t.server.requests.single;
    expect(request.method, 'POST');
    expect(request.headers['Content-Type'], 'application/json; charset=utf-8');
    expect(jsonDecode(request.body), {
      'items': [
        {'packageId': 'esim-japan-7days-1gb', 'quantity': 1}
      ]
    });
  });

  test('a map body is sent as given', () async {
    final t = makeClient();
    t.server.respond(200, '{"status":"success","data":{"id":"o1"}}');
    await t.roamify.orders.create({
      'items': [
        {'packageId': 'p1', 'quantity': 2}
      ],
      'referenceId': 'my-ref-1',
    });
    expect(t.server.requests.single.body, '{"items":[{"packageId":"p1","quantity":2}],"referenceId":"my-ref-1"}');
  });

  test('per-call timeout', () async {
    final t = makeClient();
    t.server.answer((_) => Future.delayed(const Duration(seconds: 2), () => http.Response('{}', 200)));
    await expectLater(
      t.roamify.balance.get(timeout: const Duration(milliseconds: 50)),
      throwsA(isA<RoamifyException>()
          .having((e) => e.status, 'status', isNull)
          .having((e) => e.message, 'message', contains('timed out'))
          .having((e) => e.cause, 'cause', isA<TimeoutException>())),
    );
  });

  group('decoding', () {
    test('packages with pagination and unknown fields', () async {
      final t = makeClient();
      t.server.respond(200, '''
      {
        "status": "success",
        "brandNewTopLevel": {"x": 1},
        "data": {
          "packages": [
            {
              "countryName": "Japan", "countryCode": "JP", "geography": "local", "somethingNew": [1, 2, 3],
              "packages": [
                {"packageId": "esim-japan-7days-1gb-all", "package": "Japan 1GB 7 days", "day": 7, "price": 4.5,
                 "isUnlimited": false, "dataAmount": 1, "dataUnit": "GB", "notes": ["Hotspot allowed"], "futureFlag": true}
              ]
            }
          ]
        },
        "pagination": {"page": 1, "pageSize": 50, "totalItems": 1, "totalPages": 1}
      }''');
      final result = await t.roamify.esims.listPackages(countryCode: 'JP');
      expect(pathAndQuery(t.server.requests.single), '/api/esim/packages?countryCode=JP');
      expect(result.status, 'success');
      expect(result.pagination!.totalItems, 1);
      final country = result.data!.packages.single;
      expect(country.countryCode, 'JP');
      final package = country.packages.single;
      expect(package.packageId, 'esim-japan-7days-1gb-all');
      expect(package.price, 4.5);
      expect(package.notes, ['Hotspot allowed']);
    });

    test('order', () async {
      final t = makeClient();
      t.server.respond(200, '''
      {"status":"success","data":{"id":"5e3f6c1a","referenceId":"my-ref-1","orderType":"esim","status":"COMPLETED",
        "total":4.5,"currency":"USD","createdAt":1731837539,
        "items":[{"esimId":"b06036c5","packageId":"esim-japan-7days-1gb-all","type":"esim","price":4.5,"newItemField":true}],
        "unexpected":"ignored"}}''');
      final order = await t.roamify.orders.get(referenceId: 'my-ref-1');
      expect(pathAndQuery(t.server.requests.single), '/api/esim/order?referenceId=my-ref-1');
      expect(order.data!.id, '5e3f6c1a');
      expect(order.data!.total, 4.5);
      expect(order.data!.items.single.esimId, 'b06036c5');
    });

    test('provision returns data as plain JSON', () async {
      final t = makeClient();
      t.server.respond(200, '{"status":"success","data":[{"id":"e1","iccid":"894000000000029365","newField":1}]}');
      final result = await t.roamify.esims.provision(ApplyEsimProfileRequest(referenceId: 'my-ref-1'));
      expect(jsonDecode(t.server.requests.single.body), {'referenceId': 'my-ref-1'});
      expect(result.data, isA<List<dynamic>>());
      expect((result.data as List).first['iccid'], '894000000000029365');
    });

    test('usage and rates, with UTF-8 text', () async {
      final t = makeClient();
      t.server
        ..respond(200, '{"status":"success","data":{"iccid":"894000000000029365","remainingData":0.25,"extra":{}}}')
        ..answer((_) => http.Response.bytes(
            utf8.encode('{"status":"success","data":[{"code":"JPY","name":"Japanese yen ¥"}]}'), 200,
            headers: {'content-type': 'application/json'}));
      final usage = await t.roamify.esims.getUsage(iccid: '894000000000029365');
      expect(usage.data!.remainingData, 0.25);
      final currencies = await t.roamify.rates.listCurrencies();
      expect(currencies.data.single.name, 'Japanese yen ¥');
    });

    test('an undecodable success answer becomes a RoamifyException', () async {
      final t = makeClient();
      t.server.respond(200, '<html>not json</html>', headers: {'content-type': 'text/html'});
      await expectLater(
        t.roamify.balance.get(),
        throwsA(isA<RoamifyException>()
            .having((e) => e.status, 'status', 200)
            .having((e) => e.body, 'body', '<html>not json</html>')),
      );
    });
  });

  group('errors', () {
    test('{message, status: failed}', () async {
      final t = makeClient();
      t.server.respond(404, '{"message":"API key not found","status":"failed"}', headers: {'x-request-id': 'req-1'});
      final error = await t.roamify.balance
          .get()
          .then<RoamifyException?>((_) => null, onError: (Object e) => e as RoamifyException);
      expect(error!.status, 404);
      expect(error.message, 'API key not found');
      expect(error.code, isNull);
      expect((error.body as Map)['status'], 'failed');
      expect(error.headers['x-request-id'], 'req-1');
    });

    test('refund form with code', () async {
      final t = makeClient();
      t.server.respond(422,
          '{"message":"The eSIM cannot be refunded","status":"failed","code":"REFUND_NOT_ELIGIBLE","reasons":[{"code":"DATA_USED","message":"Data was used"}]}');
      await expectLater(
        t.roamify.refunds.create({'productType': 'esim', 'iccid': '8940', 'reason': 'OTHER'}),
        throwsA(isA<RoamifyException>()
            .having((e) => e.status, 'status', 422)
            .having((e) => e.code, 'code', 'REFUND_NOT_ELIGIBLE')
            .having((e) => e.message, 'message', 'The eSIM cannot be refunded')
            .having((e) => (e.body as Map)['reasons'][0]['code'], 'reasons', 'DATA_USED')),
      );
    });

    test('{error} validation form', () async {
      final t = makeClient();
      t.server.respond(400, '{"error":"\\"packageId\\" is required"}');
      await expectLater(
        t.roamify.orders.create({
          'items': [
            {'quantity': 1}
          ]
        }),
        throwsA(isA<RoamifyException>()
            .having((e) => e.status, 'status', 400)
            .having((e) => e.message, 'message', '"packageId" is required')
            .having((e) => e.code, 'code', isNull)),
      );
    });

    test('instant order recovery is in the body', () async {
      final t = makeClient();
      t.server.respond(400,
          '{"message":"This package needs a travel date","status":"failed","recovery":{"orderId":"o1","referenceId":"my-ref-1","hint":"Apply with a startDate"}}');
      await expectLater(
        t.roamify.orders.createInstant({'items': []}),
        throwsA(isA<RoamifyException>().having((e) => (e.body as Map)['recovery']['orderId'], 'recovery', 'o1')),
      );
    });

    test('non-JSON error uses the HTTP reason', () async {
      final t = makeClient();
      t.server.respond(502, 'upstream down', headers: {'content-type': 'text/plain'}, reason: 'Bad Gateway');
      await expectLater(
        t.roamify.esims.listCountries(),
        throwsA(isA<RoamifyException>()
            .having((e) => e.status, 'status', 502)
            .having((e) => e.message, 'message', 'Bad Gateway')
            .having((e) => e.body, 'body', 'upstream down')),
      );
    });

    test('network error', () async {
      final t = makeClient();
      final cause = http.ClientException('connection refused');
      t.server.fail(cause);
      await expectLater(
        t.roamify.balance.get(),
        throwsA(isA<RoamifyException>()
            .having((e) => e.status, 'status', isNull)
            .having((e) => e.cause, 'cause', same(cause))
            .having((e) => e.body, 'body', isNull)
            .having((e) => e.message, 'message', contains('connection refused'))),
      );
    });
  });
}
