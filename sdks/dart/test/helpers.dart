import 'dart:async';
import 'dart:collection';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:roamify/roamify.dart';

const testKey = 'test_key_123';

typedef Answer = FutureOr<http.Response> Function(http.Request request);

/// A fake transport (package:http's MockClient): records requests and answers from a queue. No network.
class FakeServer {
  final requests = <http.Request>[];
  final _answers = Queue<Answer>();

  late final client = MockClient((request) async {
    requests.add(request);
    if (_answers.isEmpty) throw StateError('FakeServer: no answer queued for ${request.method} ${request.url}');
    return _answers.removeFirst()(request);
  });

  FakeServer respond(int status, String body, {Map<String, String>? headers, String? reason}) {
    _answers.add((_) => http.Response(body, status,
        headers: {'content-type': 'application/json; charset=utf-8', ...?headers}, reasonPhrase: reason));
    return this;
  }

  FakeServer answer(Answer answer) {
    _answers.add(answer);
    return this;
  }

  FakeServer fail(Object error) {
    _answers.add((_) => throw error);
    return this;
  }
}

class TestSetup {
  TestSetup(this.roamify, this.server, this.delays);
  final Roamify roamify;
  final FakeServer server;
  final List<Duration> delays;
}

TestSetup makeClient({int maxRetries = 0, Duration timeout = const Duration(seconds: 60)}) {
  final server = FakeServer();
  final roamify = Roamify(testKey,
      baseUrl: 'http://roamify.test', maxRetries: maxRetries, timeout: timeout, httpClient: server.client);
  final delays = <Duration>[];
  roamify.transport
    ..sleep = ((delay) async {
      delays.add(delay);
    })
    ..jitter = (() => 1.0);
  return TestSetup(roamify, server, delays);
}

String pathAndQuery(http.Request request) => request.url.path + (request.url.hasQuery ? '?${request.url.query}' : '');
