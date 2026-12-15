// Hand-written (see .openapi-generator-ignore).
package com.getroamify.sdk;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.util.Locale;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/** Verifies the {@code X-Roamify-Signature} header of a webhook: the hex HMAC-SHA256 of the raw body, keyed with the webhook secret. */
public final class Webhooks {
  public static final String WEBHOOK_SIGNATURE_HEADER = "X-Roamify-Signature";

  private Webhooks() {}

  /**
   * @param rawBody the request body exactly as received (not re-encoded JSON)
   * @param signature the {@code X-Roamify-Signature} header
   * @param secret your webhook secret
   * @return whether the signature matches; false when the signature or the secret is empty or missing
   */
  public static boolean verifySignature(String rawBody, String signature, String secret) {
    return verifySignature(rawBody == null ? new byte[0] : rawBody.getBytes(StandardCharsets.UTF_8), signature, secret);
  }

  /** As {@link #verifySignature(String, String, String)}, for the raw body as bytes. */
  public static boolean verifySignature(byte[] rawBody, String signature, String secret) {
    if (signature == null || secret == null || secret.isEmpty()) {
      return false;
    }
    String given = signature.trim().toLowerCase(Locale.ROOT);
    if (given.isEmpty()) {
      return false;
    }
    String expected = hmacHex(rawBody == null ? new byte[0] : rawBody, secret);
    return MessageDigest.isEqual(expected.getBytes(StandardCharsets.US_ASCII), given.getBytes(StandardCharsets.UTF_8));
  }

  private static String hmacHex(byte[] body, String secret) {
    try {
      Mac mac = Mac.getInstance("HmacSHA256");
      mac.init(new SecretKeySpec(secret.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
      byte[] digest = mac.doFinal(body);
      StringBuilder hex = new StringBuilder(digest.length * 2);
      for (byte b : digest) {
        hex.append(Character.forDigit((b >> 4) & 0xf, 16)).append(Character.forDigit(b & 0xf, 16));
      }
      return hex.toString();
    } catch (GeneralSecurityException e) {
      throw new IllegalStateException("HmacSHA256 is not available", e);
    }
  }
}
