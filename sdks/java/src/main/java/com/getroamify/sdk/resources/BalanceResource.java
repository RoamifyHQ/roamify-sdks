// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.BalanceApi;
import com.getroamify.sdk.model.BalanceResponse;

/** The {@code balance} resource of the Roamify client: 1 method. */
public final class BalanceResource {
  private final Transport transport;
  private final BalanceApi balanceApi;

  /** Made by the Roamify client; use {@code roamify.balance()}. */
  public BalanceResource(Transport transport) {
    this.transport = transport;
    this.balanceApi = new BalanceApi(transport.apiClient());
  }

  /** Get account balance. GET /api/balance */
  public BalanceResponse get() {
    return get(null);
  }

  public BalanceResponse get(RequestOptions options) {
    return transport.call("getBalance", options, null, () -> balanceApi.getBalance());
  }
}
