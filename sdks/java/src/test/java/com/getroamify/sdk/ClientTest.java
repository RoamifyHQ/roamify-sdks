package com.getroamify.sdk;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.getroamify.sdk.model.ApplyEsimProfileRequest;
import com.getroamify.sdk.model.ApplyEsimProfileResponse;
import com.getroamify.sdk.model.CreateEsimOrderRequest;
import com.getroamify.sdk.model.EsimOrderResponse;
import com.getroamify.sdk.model.EsimPackagesResponse;
import com.getroamify.sdk.model.EsimUsageResponse;
import com.getroamify.sdk.model.HealthResponse;
import com.getroamify.sdk.model.OrderItemInput;
import com.getroamify.sdk.params.EsimsGetUsageParams;
import com.getroamify.sdk.params.EsimsListPackagesParams;
import java.time.Duration;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;

class ClientTest {
  @Test
  void productionIsTheDefaultEnvironment() {
    assertEquals("https://api.getroamify.com", Roamify.builder().apiKey("k").build().baseUrl());
    assertEquals("https://api.getroamify.com", new Roamify("k").baseUrl());
    assertEquals("https://api.getroamify.com",
        Roamify.builder().apiKey("k").environment(Roamify.Environment.PRODUCTION).build().baseUrl());
  }

  @Test
  void developmentEnvironment() {
    assertEquals("https://api-dev.getroamify.com",
        Roamify.builder().apiKey("k").environment(Roamify.Environment.DEVELOPMENT).build().baseUrl());
    assertEquals("https://api-dev.getroamify.com",
        Roamify.builder().apiKey("k").environment("development").build().baseUrl());
  }

  @Test
  void baseUrlWinsOverEnvironment() {
    Roamify roamify = Roamify.builder().apiKey("k").environment(Roamify.Environment.DEVELOPMENT)
        .baseUrl("http://localhost:4010/").build();
    assertEquals("http://localhost:4010", roamify.baseUrl());
  }

  @Test
  void unknownEnvironmentIsRejected() {
    IllegalArgumentException e = assertThrows(IllegalArgumentException.class,
        () -> Roamify.builder().apiKey("k").environment("sandbox"));
    assertTrue(e.getMessage().contains("sandbox"));
    assertThrows(IllegalArgumentException.class, () -> Roamify.builder().apiKey("k").baseUrl("ftp://x").build());
  }

  @Test
  void missingKeyFailsClearly() {
    assumeTrue(System.getenv("ROAMIFY_API_KEY") == null, "ROAMIFY_API_KEY is set");
    IllegalArgumentException e = assertThrows(IllegalArgumentException.class, () -> Roamify.builder().build());
    assertTrue(e.getMessage().contains("ROAMIFY_API_KEY"));
    assertThrows(IllegalArgumentException.class, () -> new Roamify(" "));
  }

  @Test
  void sendsBearerAuthAndUserAgent() throws Exception {
    try (TestServer server = new TestServer()) {
      Roamify roamify = server.client().build();
      roamify.balance().get();
      assertEquals("Bearer test-key", server.last().header("Authorization"));
      assertEquals("roamify-java/0.2.0", server.last().header("User-Agent"));

      // Also on a public endpoint (the API ignores it there).
      server.answer(200, "{\"status\":\"success\",\"data\":\"2026-12-15T09:30:00.000Z\"}");
      HealthResponse health = roamify.health().check();
      assertEquals("/api/health", server.last().rawPath);
      assertEquals("Bearer test-key", server.last().header("Authorization"));
      assertEquals("roamify-java/0.2.0", server.last().header("User-Agent"));
      assertEquals(2026, health.getData().getYear());
    }
  }

  @Test
  void decodesPackagesWithUnknownFields() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(200, "{\"status\":\"success\",\"brandNewTopLevel\":1,\"data\":{\"packages\":[{\"countryName\":\"Japan\","
          + "\"countryCode\":\"JP\",\"region\":\"Asia\",\"somethingNew\":{\"x\":1},\"packages\":[{\"packageId\":\"esim-jp-1gb-7d\","
          + "\"package\":\"Japan 1GB 7 days\",\"price\":4.5,\"dataAmount\":1024,\"dataUnit\":\"MB\",\"day\":7,"
          + "\"isUnlimited\":false,\"futureField\":true}]}]},\"pagination\":{\"page\":1,\"pageSize\":50,\"totalItems\":1,"
          + "\"totalPages\":1}}");
      EsimPackagesResponse r = server.client().build().esims()
          .listPackages(new EsimsListPackagesParams().countryCode("JP").pageSize(50).isUnlimited(false).gbs(1.5));
      assertEquals("success", r.getStatus());
      assertEquals("JP", r.getData().getPackages().get(0).getCountryCode());
      assertEquals("esim-jp-1gb-7d", r.getData().getPackages().get(0).getPackages().get(0).getPackageId());
      assertEquals(1, r.getPagination().getTotalItems());
      assertEquals("/api/esim/packages", server.last().rawPath);
      assertEquals("pageSize=50&countryCode=JP&gbs=1.5&isUnlimited=false", server.last().rawQuery);
    }
  }

  @Test
  void createsAnOrderFromTheModelAndReadsUsage() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(200, "{\"status\":\"success\",\"data\":{\"id\":\"ord_1\",\"referenceId\":\"my-ref-1\","
          + "\"status\":\"COMPLETED\",\"newThing\":[1,2],\"items\":[{\"packageId\":\"esim-jp-1gb-7d\",\"quantity\":1}]}}");
      server.answer(200, "{\"status\":\"success\",\"data\":{\"iccid\":\"8988000000000000001\",\"allowedData\":1024,\"remainingData\":512.5,"
          + "\"mystery\":\"x\"}}");
      Roamify roamify = server.client().build();
      EsimOrderResponse order = roamify.orders().create(new CreateEsimOrderRequest()
          .referenceId("my-ref-1")
          .addItemsItem(new OrderItemInput().packageId("esim-jp-1gb-7d").quantity(1)));
      assertEquals("ord_1", order.getData().getId());
      assertEquals("POST", server.last().method);
      assertEquals("/api/esim/order", server.last().rawPath);
      Map<?, ?> sent = new ObjectMapper().readValue(server.last().body, Map.class);
      assertEquals("my-ref-1", sent.get("referenceId"));
      assertEquals("application/json", server.last().header("Content-Type"));

      EsimUsageResponse usage = roamify.esims().getUsage(new EsimsGetUsageParams().iccid("8988000000000000001"));
      assertNotNull(usage.getData());
      assertEquals("iccid=8988000000000000001", server.last().rawQuery);
    }
  }

  @Test
  void mapBodiesAreSentAsTheyAre() throws Exception {
    try (TestServer server = new TestServer()) {
      server.client().build().orders().create(Map.of(
          "items", List.of(Map.of("packageId", "esim-jp-1gb-7d", "quantity", 1)),
          "referenceId", "my-ref-2",
          "notInTheModelYet", true));
      Map<?, ?> sent = new ObjectMapper().readValue(server.last().body, Map.class);
      assertEquals("my-ref-2", sent.get("referenceId"));
      assertEquals(true, sent.get("notInTheModelYet"));
      assertEquals("POST", server.last().method);
    }
  }

  @Test
  void applyReturnsDataAsPlainJson() throws Exception {
    try (TestServer server = new TestServer()) {
      server.answer(200, "{\"status\":\"success\",\"data\":[{\"esimId\":\"e1\",\"iccid\":\"8988\"}]}");
      ApplyEsimProfileResponse r = server.client().build().esims().provision(new ApplyEsimProfileRequest().referenceId("my-ref-1"));
      List<?> list = assertInstanceOf(List.class, r.getData());
      assertEquals("e1", ((Map<?, ?>) list.get(0)).get("esimId"));
    }
  }

  @Test
  void requiredArgumentsAreChecked() {
    Roamify roamify = Roamify.builder().apiKey("k").baseUrl("http://127.0.0.1:9").build();
    assertThrows(IllegalArgumentException.class, () -> roamify.vouchers().get(null));
    assertThrows(IllegalArgumentException.class, () -> roamify.esims().getUsage(new EsimsGetUsageParams()));
  }

  @Test
  void perCallTimeout() throws Exception {
    try (TestServer server = new TestServer()) {
      Roamify roamify = server.client().timeout(Duration.ofSeconds(5)).build();
      roamify.balance().get(new RequestOptions().timeout(Duration.ofSeconds(1)));
      assertEquals("/api/balance", server.last().rawPath);
      assertNull(server.last().header("X-Unexpected"));
    }
  }
}
