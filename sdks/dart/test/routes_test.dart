// Drives every entry of spec/names.json through the client and checks the HTTP method, path, query and body
// against spec/openapi.json. Each method is called with Function.apply, with the spec's path parameters as
// positional arguments and the spec's query parameters as named arguments (by their API names), so a missing or
// misnamed parameter fails. A new operation in the spec fails this test until its method exists here.
@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';

import 'package:roamify/roamify.dart';
import 'package:test/test.dart';

import 'helpers.dart';

const pathValue = 'id with space/and?slash';
const stringValue = 'a b&c/é';

class SpecParam {
  SpecParam(this.name, this.type, {required this.required});
  final String name;
  final String type;
  final bool required;
}

class SpecOperation {
  SpecOperation(this.method, this.path, this.pathParams, this.query, this.hasBody);
  final String method;
  final String path;
  final List<String> pathParams;
  final List<SpecParam> query;
  final bool hasBody;
}

Directory specDirectory() {
  for (var dir = Directory.current.absolute;; dir = dir.parent) {
    final candidate = Directory('${dir.path}/spec');
    if (File('${candidate.path}/names.json').existsSync() && File('${candidate.path}/openapi.json').existsSync()) {
      return candidate;
    }
    if (dir.parent.path == dir.path) throw StateError('spec/names.json not found above ${Directory.current.path}');
  }
}

/// Tear-offs of every client method, by `resource.method` of names.json.
Map<String, Function> clientMethods(Roamify r) => {
      'health.get': r.health.get,
      'esims.listCountries': r.esims.listCountries,
      'esims.listPackages': r.esims.listPackages,
      'esims.listCompatibleDevices': r.esims.listCompatibleDevices,
      'esims.apply': r.esims.apply,
      'esims.get': r.esims.get,
      'esims.list': r.esims.list,
      'esims.getUsage': r.esims.getUsage,
      'esims.getUsageDetails': r.esims.getUsageDetails,
      'esims.listTopUpPackages': r.esims.listTopUpPackages,
      'esims.listHistory': r.esims.listHistory,
      'esims.sendSms': r.esims.sendSms,
      'esims.createLink': r.esims.createLink,
      'esims.listEvents': r.esims.listEvents,
      'orders.create': r.orders.create,
      'orders.createInstant': r.orders.createInstant,
      'orders.createTopUp': r.orders.createTopUp,
      'orders.get': r.orders.get,
      'orders.list': r.orders.list,
      'balance.get': r.balance.get,
      'vouchers.create': r.vouchers.create,
      'vouchers.list': r.vouchers.list,
      'vouchers.get': r.vouchers.get,
      'vouchers.getByCode': r.vouchers.getByCode,
      'vouchers.revoke': r.vouchers.revoke,
      'refunds.create': r.refunds.create,
      'refunds.createBulk': r.refunds.createBulk,
      'refunds.get': r.refunds.get,
      'refunds.list': r.refunds.list,
      'refunds.cancel': r.refunds.cancel,
      'insurance.listCountries': r.insurance.listCountries,
      'insurance.listPackages': r.insurance.listPackages,
      'insurance.getPackage': r.insurance.getPackage,
      'insurance.createOrder': r.insurance.createOrder,
      'insurance.getOrder': r.insurance.getOrder,
      'insurance.listOrders': r.insurance.listOrders,
      'insurance.apply': r.insurance.apply,
      'insurance.getPolicy': r.insurance.getPolicy,
      'insurance.listPolicies': r.insurance.listPolicies,
      'exchangeRates.listCurrencies': r.exchangeRates.listCurrencies,
      'exchangeRates.get': r.exchangeRates.get,
      'affiliate.listPackages': r.affiliate.listPackages,
    };

void main() {
  final spec = specDirectory();
  final names = (jsonDecode(File('${spec.path}/names.json').readAsStringSync())['resources'] as Map)
      .map((k, v) => MapEntry(k as String, (v as Map).cast<String, String>()));
  final openapi = jsonDecode(File('${spec.path}/openapi.json').readAsStringSync()) as Map<String, dynamic>;

  final operations = <String, SpecOperation>{};
  (openapi['paths'] as Map<String, dynamic>).forEach((path, item) {
    (item as Map<String, dynamic>).forEach((method, op) {
      if (op is! Map || op['operationId'] == null) return;
      final params = (op['parameters'] as List? ?? const []).cast<Map<String, dynamic>>();
      operations[op['operationId'] as String] = SpecOperation(
        method.toUpperCase(),
        path,
        [
          for (final p in params)
            if (p['in'] == 'path') p['name'] as String
        ],
        [
          for (final p in params)
            if (p['in'] == 'query')
              SpecParam(p['name'] as String, (p['schema'] as Map)['type'] as String? ?? 'string',
                  required: p['required'] == true)
        ],
        op['requestBody'] != null,
      );
    });
  });

  test('names.json covers every operation of the spec', () {
    expect(names.values.expand((m) => m.values).toSet(), operations.keys.toSet());
  });

  test('every entry of names.json has a client method', () {
    final table = clientMethods(makeClient().roamify);
    expect(table.keys.toSet(), {
      for (final resource in names.keys)
        for (final method in names[resource]!.keys) '$resource.$method',
    });
  });

  for (final resource in names.keys) {
    for (final entry in names[resource]!.entries) {
      final method = entry.key;
      final operationId = entry.value;
      test('$resource.$method -> $operationId', () async {
        final operation = operations[operationId]!;
        final t = makeClient();
        t.server.respond(200, '{"status":"success"}');

        final function = clientMethods(t.roamify)['$resource.$method'];
        expect(function, isNotNull, reason: 'no client method for $resource.$method ($operationId)');

        var expectedPath = operation.path;
        final positional = <Object?>[];
        for (final name in operation.pathParams) {
          expectedPath = expectedPath.replaceAll('{$name}', Uri.encodeComponent(pathValue));
          positional.add(pathValue);
        }
        if (operation.hasBody) positional.add({'probe': 1});

        final named = <Symbol, Object?>{};
        final queryParts = <String>[];
        for (final q in operation.query) {
          final (value, encoded) = switch (q.type) {
            'integer' => (7, '7'),
            'number' => (1.5, '1.5'),
            'boolean' => (true, 'true'),
            _ => (stringValue, Uri.encodeComponent(stringValue)),
          };
          named[Symbol(q.name)] = value;
          queryParts.add('${q.name}=$encoded');
        }

        await (Function.apply(function!, positional, named) as Future);

        final request = t.server.requests.single;
        expect(request.method, operation.method);
        expect(pathAndQuery(request), expectedPath + (queryParts.isEmpty ? '' : '?${queryParts.join('&')}'));
        expect(request.body, operation.hasBody ? '{"probe":1}' : '');
      });
    }
  }
}
