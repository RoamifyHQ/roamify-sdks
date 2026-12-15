package com.getroamify.sdk;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Collectors;
import org.junit.jupiter.api.Test;

/**
 * Every entry of spec/names.json calls the right method and path. Driven by ../../spec, so a new operation fails here
 * until its method exists.
 */
class RoutesTest {
  private static final String PATH_VALUE = "a b/ü?#";
  private static final String TEXT_VALUE = "x y&z=1";

  private static Path spec(String name) {
    Path p = Paths.get(System.getProperty("user.dir")).resolve("../../spec").resolve(name).normalize();
    assertTrue(Files.exists(p), "missing " + p);
    return p;
  }

  private static String encode(String value) {
    return URLEncoder.encode(value, StandardCharsets.UTF_8).replace("+", "%20");
  }

  @Test
  void everyOperationCallsItsRoute() throws Exception {
    ObjectMapper json = new ObjectMapper();
    JsonNode names = json.readTree(spec("names.json").toFile()).get("resources");
    JsonNode openapi = json.readTree(spec("openapi.json").toFile());
    Map<String, String[]> operations = new LinkedHashMap<>();
    Map<String, JsonNode> operationNodes = new LinkedHashMap<>();
    for (Iterator<Map.Entry<String, JsonNode>> paths = openapi.get("paths").fields(); paths.hasNext(); ) {
      Map.Entry<String, JsonNode> path = paths.next();
      for (Iterator<Map.Entry<String, JsonNode>> ms = path.getValue().fields(); ms.hasNext(); ) {
        Map.Entry<String, JsonNode> m = ms.next();
        if (m.getValue().has("operationId")) {
          operations.put(m.getValue().get("operationId").asText(), new String[] {m.getKey().toUpperCase(), path.getKey()});
          operationNodes.put(m.getValue().get("operationId").asText(), m.getValue());
        }
      }
    }
    assertEquals(42, operations.size());

    int checked = 0;
    try (TestServer server = new TestServer()) {
      Roamify roamify = server.client().build();
      for (Iterator<Map.Entry<String, JsonNode>> rs = names.fields(); rs.hasNext(); ) {
        Map.Entry<String, JsonNode> resourceEntry = rs.next();
        String resourceName = resourceEntry.getKey();
        Method getter = Roamify.class.getMethod(resourceName);
        Object resource = getter.invoke(roamify);

        Set<String> expectedMethods = new TreeSet<>();
        resourceEntry.getValue().fieldNames().forEachRemaining(expectedMethods::add);
        Set<String> actualMethods = Arrays.stream(resource.getClass().getDeclaredMethods())
            .filter(m -> Modifier.isPublic(m.getModifiers()))
            .map(Method::getName).collect(Collectors.toCollection(TreeSet::new));
        assertEquals(expectedMethods, actualMethods, "methods of " + resourceName);

        for (Iterator<Map.Entry<String, JsonNode>> ms = resourceEntry.getValue().fields(); ms.hasNext(); ) {
          Map.Entry<String, JsonNode> entry = ms.next();
          String methodName = entry.getKey();
          String operationId = entry.getValue().asText();
          String[] route = operations.get(operationId);
          assertNotNull(route, "operation " + operationId + " is not in the spec");
          JsonNode op = operationNodes.get(operationId);
          String where = resourceName + "." + methodName + " (" + operationId + ")";

          List<JsonNode> pathParams = new ArrayList<>();
          List<JsonNode> queryParams = new ArrayList<>();
          for (JsonNode p : op.path("parameters")) {
            ("path".equals(p.get("in").asText()) ? pathParams : queryParams).add(p);
          }
          boolean hasBody = op.has("requestBody");

          // The fullest overload: path ids, then params or body, then RequestOptions.
          Method target = null;
          for (Method m : resource.getClass().getMethods()) {
            if (!m.getName().equals(methodName)) {
              continue;
            }
            Class<?>[] types = m.getParameterTypes();
            int expected = pathParams.size() + (hasBody || !queryParams.isEmpty() ? 1 : 0) + 1;
            if (types.length != expected || types[types.length - 1] != RequestOptions.class) {
              continue;
            }
            if (hasBody && types[types.length - 2] != Map.class) {
              continue;
            }
            target = m;
          }
          assertNotNull(target, "no full overload for " + where);

          Object[] args = new Object[target.getParameterCount()];
          int i = 0;
          for (int k = 0; k < pathParams.size(); k++) {
            args[i++] = PATH_VALUE;
          }
          Map<String, String> expectedQuery = new LinkedHashMap<>();
          if (hasBody) {
            args[i++] = Map.of("probe", true);
          } else if (!queryParams.isEmpty()) {
            Class<?> paramsClass = target.getParameterTypes()[i];
            Object params = paramsClass.getConstructor().newInstance();
            for (JsonNode p : queryParams) {
              String name = p.get("name").asText();
              Method setter = Arrays.stream(paramsClass.getMethods())
                  .filter(m -> m.getName().equals(name) && m.getParameterCount() == 1).findFirst()
                  .orElseThrow(() -> new AssertionError(paramsClass.getSimpleName() + " has no setter " + name));
              Class<?> type = setter.getParameterTypes()[0];
              Object value;
              String wire;
              if (type == String.class) {
                value = TEXT_VALUE;
                wire = encode(TEXT_VALUE);
              } else if (type == Integer.class) {
                value = 7;
                wire = "7";
              } else if (type == Number.class || type == BigDecimal.class) {
                value = new BigDecimal("1.5");
                wire = "1.5";
              } else if (type == Boolean.class) {
                value = Boolean.TRUE;
                wire = "true";
              } else if (type.isEnum()) {
                value = type.getEnumConstants()[0];
                wire = encode(value.toString());
              } else {
                throw new AssertionError("unexpected parameter type " + type + " in " + where);
              }
              setter.invoke(params, value);
              expectedQuery.put(name, wire);
            }
            args[i++] = params;
          }
          args[i] = null;

          int before = server.requests.size();
          target.invoke(resource, args);
          assertEquals(before + 1, server.requests.size(), where);
          TestServer.Recorded sent = server.last();

          String expectedPath = route[1];
          for (JsonNode p : pathParams) {
            expectedPath = expectedPath.replace("{" + p.get("name").asText() + "}", encode(PATH_VALUE));
          }
          assertEquals(route[0], sent.method, where);
          assertEquals(expectedPath, sent.rawPath, where);
          String expectedRawQuery = expectedQuery.entrySet().stream()
              .map(e -> e.getKey() + "=" + e.getValue()).collect(Collectors.joining("&"));
          assertEquals(expectedRawQuery.isEmpty() ? null : expectedRawQuery, sent.rawQuery, where);
          if (hasBody) {
            assertEquals("{\"probe\":true}", sent.body, where);
          }
          assertEquals("Bearer test-key", sent.header("Authorization"), where);
          checked++;
        }
      }
    }
    if (checked != operations.size()) {
      fail("names.json covers " + checked + " of " + operations.size() + " operations");
    }
  }
}
