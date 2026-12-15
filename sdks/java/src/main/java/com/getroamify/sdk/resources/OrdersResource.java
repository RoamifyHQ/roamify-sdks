// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.OrdersApi;
import com.getroamify.sdk.model.CreateEsimOrderRequest;
import com.getroamify.sdk.model.CreateTopUpOrderRequest;
import com.getroamify.sdk.model.EsimOrderResponse;
import com.getroamify.sdk.model.EsimOrdersResponse;
import com.getroamify.sdk.model.InstantEsimOrderResponse;
import com.getroamify.sdk.params.OrdersGetParams;
import com.getroamify.sdk.params.OrdersListParams;
import java.util.Map;

/** The {@code orders} resource of the Roamify client: 5 methods. */
public final class OrdersResource {
  private final Transport transport;
  private final OrdersApi ordersApi;

  /** Made by the Roamify client; use {@code roamify.orders()}. */
  public OrdersResource(Transport transport) {
    this.transport = transport;
    this.ordersApi = new OrdersApi(transport.apiClient());
  }

  /** Create eSIM order. POST /api/esim/order */
  public EsimOrderResponse create(CreateEsimOrderRequest body) {
    return create(body, null);
  }

  public EsimOrderResponse create(CreateEsimOrderRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createEsimOrder", options, null, () -> ordersApi.createEsimOrder(body));
  }

  public EsimOrderResponse create(Map<String, ?> body) {
    return create(body, null);
  }

  public EsimOrderResponse create(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createEsimOrder", options, body, () -> ordersApi.createEsimOrder(new CreateEsimOrderRequest()));
  }

  /** Create instant eSIM order. POST /api/esim/order/instant */
  public InstantEsimOrderResponse createInstant(CreateEsimOrderRequest body) {
    return createInstant(body, null);
  }

  public InstantEsimOrderResponse createInstant(CreateEsimOrderRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createInstantEsimOrder", options, null, () -> ordersApi.createInstantEsimOrder(body));
  }

  public InstantEsimOrderResponse createInstant(Map<String, ?> body) {
    return createInstant(body, null);
  }

  public InstantEsimOrderResponse createInstant(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createInstantEsimOrder", options, body, () -> ordersApi.createInstantEsimOrder(new CreateEsimOrderRequest()));
  }

  /** Create top-up order. POST /api/esim/order/topup */
  public EsimOrderResponse createTopUp(CreateTopUpOrderRequest body) {
    return createTopUp(body, null);
  }

  public EsimOrderResponse createTopUp(CreateTopUpOrderRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createTopUpOrder", options, null, () -> ordersApi.createTopUpOrder(body));
  }

  public EsimOrderResponse createTopUp(Map<String, ?> body) {
    return createTopUp(body, null);
  }

  public EsimOrderResponse createTopUp(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createTopUpOrder", options, body, () -> ordersApi.createTopUpOrder(new CreateTopUpOrderRequest()));
  }

  /** Get eSIM order. GET /api/esim/order */
  public EsimOrderResponse get() {
    return get(null, null);
  }

  public EsimOrderResponse get(OrdersGetParams params) {
    return get(params, null);
  }

  public EsimOrderResponse get(OrdersGetParams params, RequestOptions options) {
    OrdersGetParams p = params == null ? new OrdersGetParams() : params;
    return transport.call("getEsimOrder", options, null, () -> ordersApi.getEsimOrder(p.getOrderId(), p.getReferenceId()));
  }

  /** Get eSIM orders. GET /api/esim/orders */
  public EsimOrdersResponse list() {
    return list(null, null);
  }

  public EsimOrdersResponse list(OrdersListParams params) {
    return list(params, null);
  }

  public EsimOrdersResponse list(OrdersListParams params, RequestOptions options) {
    OrdersListParams p = params == null ? new OrdersListParams() : params;
    return transport.call("listEsimOrders", options, null, () -> ordersApi.listEsimOrders(p.getStatus(), p.getLimit()));
  }
}
