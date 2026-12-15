package com.getroamify.sdk;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.getroamify.sdk.model.CreateEsimOrderRequest;
import com.getroamify.sdk.model.CreateRefundRequest;
import com.getroamify.sdk.model.OrderItemInput;
import com.getroamify.sdk.model.RefundReason;
import com.getroamify.sdk.params.EsimsListPackagesParams;
import java.io.IOException;
import java.net.ServerSocket;
import java.util.Map;
import org.junit.jupiter.api.Test;

class ErrorsTest {
  @Test
  void messageAndStatusForm() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(404, "{\"message\":\"API key not found\",\"status\":\"failed\"}", Map.of("X-Request-Id", "req_1"));
      RoamifyException e = assertThrows(RoamifyException.class, () -> server.client().build().balance().get());
      assertEquals(404, e.getStatus());
      assertEquals("API key not found", e.getMessage());
      assertNull(e.getErrorCode());
      assertEquals("failed", ((Map<?, ?>) e.getBody()).get("status"));
      assertEquals("req_1", e.getHeaders().entrySet().stream()
          .filter(h -> h.getKey().equalsIgnoreCase("X-Request-Id")).findFirst().get().getValue().get(0));
    }
  }

  @Test
  void refundFormCarriesACode() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(422, "{\"message\":\"This eSIM can no longer be refunded\",\"status\":\"failed\","
          + "\"code\":\"REFUND_NOT_ELIGIBLE\",\"issues\":[]}");
      RoamifyException e = assertThrows(RoamifyException.class,
          () -> server.client().build().refunds().create(new CreateRefundRequest().productType("esim").reason(RefundReason.NO_CONNECTIVITY).iccid("8988")));
      assertEquals(422, e.getStatus());
      assertEquals("REFUND_NOT_ELIGIBLE", e.getErrorCode());
      assertEquals("This eSIM can no longer be refunded", e.getMessage());
    }
  }

  @Test
  void errorForm() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(400, "{\"error\":\"\\\"pageSize\\\" must be less than or equal to 250\"}");
      RoamifyException e = assertThrows(RoamifyException.class,
          () -> server.client().build().esims().listPackages(new EsimsListPackagesParams().page(1)));
      assertEquals(400, e.getStatus());
      assertEquals("\"pageSize\" must be less than or equal to 250", e.getMessage());
      assertNull(e.getErrorCode());
    }
  }

  @Test
  void instantOrderRecoveryIsInTheBody() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(400, "{\"message\":\"Package requires a travel date\",\"status\":\"failed\","
          + "\"recovery\":{\"orderId\":\"ord_9\",\"referenceId\":\"r9\",\"hint\":\"POST /api/esim/apply\"}}");
      RoamifyException e = assertThrows(RoamifyException.class, () -> server.client().build().orders()
          .createInstant(new CreateEsimOrderRequest().addItemsItem(new OrderItemInput().packageId("p").quantity(1))));
      Map<?, ?> recovery = (Map<?, ?>) ((Map<?, ?>) e.getBody()).get("recovery");
      assertEquals("ord_9", recovery.get("orderId"));
    }
  }

  @Test
  void nonJsonBodyFallsBackToTheReason() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(502, "<html>bad gateway</html>");
      RoamifyException e = assertThrows(RoamifyException.class, () -> server.client().build().balance().get());
      assertEquals(502, e.getStatus());
      assertEquals("Bad Gateway", e.getMessage());
      assertEquals("<html>bad gateway</html>", e.getBody());
    }
  }

  @Test
  void networkError() throws IOException {
    int port;
    try (ServerSocket socket = new ServerSocket(0)) {
      port = socket.getLocalPort();
    }
    Roamify roamify = Roamify.builder().apiKey("k").baseUrl("http://127.0.0.1:" + port).build();
    RoamifyException e = assertThrows(RoamifyException.class, () -> roamify.balance().get());
    assertNull(e.getStatus());
    assertInstanceOf(IOException.class, e.getCause());
    assertTrue(e.getMessage().startsWith("Network error"));
  }
}
