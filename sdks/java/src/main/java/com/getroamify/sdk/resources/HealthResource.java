// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.HealthApi;
import com.getroamify.sdk.model.HealthResponse;

/** The {@code health} resource of the Roamify client: 1 method. */
public final class HealthResource {
  private final Transport transport;
  private final HealthApi healthApi;

  /** Made by the Roamify client; use {@code roamify.health()}. */
  public HealthResource(Transport transport) {
    this.transport = transport;
    this.healthApi = new HealthApi(transport.apiClient());
  }

  /** Check API health. GET /api/health */
  public HealthResponse check() {
    return check(null);
  }

  public HealthResponse check(RequestOptions options) {
    return transport.call("getHealth", options, null, () -> healthApi.getHealth());
  }
}
