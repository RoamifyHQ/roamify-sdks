import 'dart:convert';

import 'package:roamify/roamify.dart';
import 'package:test/test.dart';

const secret = 'whsec_test';
const body = '{"event":"esim.status","iccid":"8988000000000000001"}';
const signature = '5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973';

void main() {
  test('header name', () {
    expect(Webhooks.signatureHeader, 'X-Roamify-Signature');
    expect(webhookSignatureHeader, 'X-Roamify-Signature');
  });

  test('shared test vector matches (string and bytes)', () {
    expect(Webhooks.verifySignature(body, signature, secret), isTrue);
    expect(Webhooks.verifySignature(utf8.encode(body), signature, secret), isTrue);
  });

  test('uppercase hex and surrounding whitespace match', () {
    expect(Webhooks.verifySignature(body, '  ${signature.toUpperCase()}\n', secret), isTrue);
  });

  test('mismatch fails', () {
    expect(Webhooks.verifySignature(body, signature.replaceAll('5', '6'), secret), isFalse);
    expect(Webhooks.verifySignature(body, signature, 'whsec_other'), isFalse);
    expect(Webhooks.verifySignature(body, 'not-hex', secret), isFalse);
    expect(Webhooks.verifySignature(body, signature.substring(2), secret), isFalse);
  });

  test('a one-byte body change fails', () {
    expect(Webhooks.verifySignature(body.replaceAll('001', '002'), signature, secret), isFalse);
  });

  test('empty or missing signature or secret fails', () {
    expect(Webhooks.verifySignature(body, null, secret), isFalse);
    expect(Webhooks.verifySignature(body, '', secret), isFalse);
    expect(Webhooks.verifySignature(body, signature, null), isFalse);
    expect(Webhooks.verifySignature(body, signature, ''), isFalse);
  });
}
