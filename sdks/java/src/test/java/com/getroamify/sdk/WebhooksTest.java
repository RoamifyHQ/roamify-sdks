package com.getroamify.sdk;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import org.junit.jupiter.api.Test;

class WebhooksTest {
  private static final String SECRET = "whsec_test";
  private static final String BODY = "{\"event\":\"esim.status\",\"iccid\":\"8988000000000000001\"}";
  private static final String SIGNATURE = "5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973";

  @Test
  void sharedTestVector() {
    assertEquals("X-Roamify-Signature", Webhooks.WEBHOOK_SIGNATURE_HEADER);
    assertTrue(Webhooks.verifySignature(BODY, SIGNATURE, SECRET));
    assertTrue(Webhooks.verifySignature(BODY.getBytes(StandardCharsets.UTF_8), SIGNATURE, SECRET));
  }

  @Test
  void uppercaseHexAndWhitespace() {
    assertTrue(Webhooks.verifySignature(BODY, SIGNATURE.toUpperCase(), SECRET));
    assertTrue(Webhooks.verifySignature(BODY, "  " + SIGNATURE + "\n", SECRET));
  }

  @Test
  void mismatches() {
    assertFalse(Webhooks.verifySignature(BODY, "0" + SIGNATURE.substring(1), SECRET));
    assertFalse(Webhooks.verifySignature(BODY.replace("0001", "0002"), SIGNATURE, SECRET));
    assertFalse(Webhooks.verifySignature(BODY + " ", SIGNATURE, SECRET));
    assertFalse(Webhooks.verifySignature(BODY, SIGNATURE, "whsec_other"));
  }

  @Test
  void emptyOrMissing() {
    assertFalse(Webhooks.verifySignature(BODY, "", SECRET));
    assertFalse(Webhooks.verifySignature(BODY, null, SECRET));
    assertFalse(Webhooks.verifySignature(BODY, SIGNATURE, ""));
    assertFalse(Webhooks.verifySignature(BODY, SIGNATURE, null));
  }
}
