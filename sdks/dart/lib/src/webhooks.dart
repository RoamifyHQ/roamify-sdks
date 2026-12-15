// Hand-written (listed in .openapi-generator-ignore).
import 'dart:convert';

import 'package:crypto/crypto.dart';

/// The header that carries a webhook's signature.
const String webhookSignatureHeader = 'X-Roamify-Signature';

/// Verifies the signature Roamify sends with each webhook.
abstract final class Webhooks {
  /// The header that carries the signature: `X-Roamify-Signature`.
  static const String signatureHeader = webhookSignatureHeader;

  /// Checks [signature] (hex HMAC-SHA256 of the raw request body with the webhook [secret]) in constant time.
  ///
  /// [rawBody] is the body exactly as received, before any JSON parsing: a `String` (UTF-8 encoded here) or
  /// the bytes (`List<int>`). Returns false when the signature does not match, or when the signature or the
  /// secret is empty.
  static bool verifySignature(Object rawBody, String? signature, String? secret) {
    if (signature == null || secret == null || secret.isEmpty) return false;
    final given = _decodeHex(signature.trim());
    if (given == null || given.isEmpty) return false;

    final List<int> bytes;
    if (rawBody is String) {
      bytes = utf8.encode(rawBody);
    } else if (rawBody is List<int>) {
      bytes = rawBody;
    } else {
      throw ArgumentError.value(rawBody, 'rawBody', 'must be a String or a List<int>');
    }

    final expected = Hmac(sha256, utf8.encode(secret)).convert(bytes).bytes;
    if (expected.length != given.length) return false;
    var diff = 0;
    for (var i = 0; i < expected.length; i++) {
      diff |= expected[i] ^ given[i];
    }
    return diff == 0;
  }

  static List<int>? _decodeHex(String hex) {
    if (hex.length.isOdd) return null;
    final out = List<int>.filled(hex.length ~/ 2, 0);
    for (var i = 0; i < out.length; i++) {
      final value = int.tryParse(hex.substring(i * 2, i * 2 + 2), radix: 16);
      if (value == null) return null;
      out[i] = value;
    }
    return out;
  }
}
