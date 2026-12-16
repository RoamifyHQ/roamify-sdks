# frozen_string_literal: true

require "test_helper"

class EnvironmentTest < Minitest::Test
  def test_production_is_the_default
    assert_equal "https://api.getroamify.com", Roamify::Client.new(api_key: "k").base_url
  end

  def test_both_environments
    assert_equal "https://api.getroamify.com", Roamify::Client.new(api_key: "k", environment: :production).base_url
    assert_equal "https://api-dev.getroamify.com", Roamify::Client.new(api_key: "k", environment: :development).base_url
    assert_equal "https://api-dev.getroamify.com", Roamify::Client.new(api_key: "k", environment: "development").base_url
  end

  def test_base_url_wins_over_environment
    client = Roamify::Client.new(api_key: "k", environment: :development, base_url: "http://localhost:4010/")
    assert_equal "http://localhost:4010", client.base_url
  end

  def test_unknown_environment_is_rejected
    error = assert_raises(ArgumentError) { Roamify::Client.new(api_key: "k", environment: :staging) }
    assert_match(/Unknown environment/, error.message)
  end

  def test_base_url_must_be_http
    assert_raises(ArgumentError) { Roamify::Client.new(api_key: "k", base_url: "ftp://example.test") }
  end

  def test_negative_max_retries_is_rejected
    assert_raises(ArgumentError) { Roamify::Client.new(api_key: "k", max_retries: -1) }
  end

  def test_missing_api_key
    with_env(nil) do
      error = assert_raises(ArgumentError) { Roamify::Client.new }
      assert_match(/ROAMIFY_API_KEY/, error.message)
    end
  end

  def test_api_key_from_environment_variable
    with_env("env-key") do
      transport = FakeTransport.new([200, { status: "success", data: { balance: 1, currency: "USD" } }])
      Roamify::Client.new(transport: transport).balance.get
      assert_equal "Bearer env-key", transport.requests.first.headers["Authorization"]
    end
  end

  def test_defaults
    client = Roamify::Client.new(api_key: "k")
    assert_equal 0, client.max_retries
    assert_equal 60, client.timeout
    assert_equal "0.2.0", Roamify::VERSION
    refute_includes client.inspect, "k\""
  end

  private

  def with_env(value)
    saved = ENV.fetch("ROAMIFY_API_KEY", nil)
    value.nil? ? ENV.delete("ROAMIFY_API_KEY") : ENV["ROAMIFY_API_KEY"] = value
    yield
  ensure
    saved.nil? ? ENV.delete("ROAMIFY_API_KEY") : ENV["ROAMIFY_API_KEY"] = saved
  end
end

class HeadersTest < Minitest::Test
  include ClientHelpers

  def test_auth_and_user_agent_on_every_request_including_public_ones
    client, transport, = client_with([200, { status: "success", data: "2026-12-15T09:30:00.000Z" }],
                                     [200, { status: "success", data: { balance: 3, currency: "USD" } }])
    health = client.health.check # public endpoint
    assert_equal 2026, health.data.year
    client.balance.get
    transport.requests.each do |request|
      assert_equal "Bearer test-key", request.headers["Authorization"]
      assert_equal "roamify-ruby/0.2.0", request.headers["User-Agent"]
      assert_equal 60, request.timeout
    end
  end

  def test_per_call_timeout
    client, transport, = client_with([200, {}], timeout: 10)
    client.balance.get(request_options: { timeout: 2 })
    assert_equal 2, transport.requests.first.timeout
  end
end

class DecodingTest < Minitest::Test
  include ClientHelpers

  PACKAGES = {
    status: "success",
    data: {
      packages: [{
        id: "japan-esims", countryName: "Japan", countryCode: "JP", countrySlug: "japan", region: "Asia",
        geography: "local", minPrice: 5, maxPrice: 20, image: nil, futureField: { x: 1 },
        signals: [{ code: "JP", name: "Japan", networks: %w[4G 5G], carriers: ["SoftBank"] }],
        packages: [{ packageId: "esim-japan-7days-1gb-all", package: "1 GB - 7 Days", plan: "data-only",
                     activation: "first-use", day: 7, price: 5.5, isUnlimited: false, dataAmount: 1024,
                     dataUnit: "MB", notes: [], brandNewField: true }]
      }]
    },
    pagination: { page: 1, pageSize: 50, totalItems: 1, totalPages: 1, hasNextPage: false, hasPreviousPage: false },
    requestId: "unknown-top-level"
  }.freeze

  def test_packages_with_unknown_fields
    client, transport, = client_with([200, PACKAGES])
    result = client.esims.list_packages(country_code: "JP", page_size: 10)
    assert_instance_of Roamify::EsimPackagesResponse, result
    assert_equal "/api/esim/packages?countryCode=JP&pageSize=10", transport.requests.first.url.sub(client.base_url, "")
    destination = result.data.packages.first
    assert_equal "JP", destination.country_code
    assert_equal "SoftBank", destination.signals.first.carriers.first
    package = destination.packages.first
    assert_equal "esim-japan-7days-1gb-all", package.package_id
    assert_in_delta 5.5, package.price
    assert_equal 1, result.pagination.total_items
    assert_equal false, result.pagination.has_next_page
  end

  def test_order_with_reference_id
    client, transport, = client_with([200, { status: "success", data: {
      id: "67bb", referenceId: "my-order-42", orderType: "api", status: "COMPLETED", total: 5, currency: "USD",
      createdAt: 1_731_837_535, extra: "x",
      items: [{ esimId: "b060", packageId: "esim-japan-7days-1gb-all", price: 5, currency: "USD" }]
    } }])
    order = client.orders.create(items: [{ packageId: "esim-japan-7days-1gb-all", quantity: 1 }],
                                 referenceId: "my-order-42")
    request = transport.requests.first
    assert_equal :post, request.method
    assert_equal "application/json", request.headers["Content-Type"]
    assert_equal({ "items" => [{ "packageId" => "esim-japan-7days-1gb-all", "quantity" => 1 }],
                   "referenceId" => "my-order-42" }, JSON.parse(request.body))
    assert_equal "my-order-42", order.data.reference_id
    assert_equal 1_731_837_535, order.data.created_at
    assert_equal "b060", order.data.items.first.esim_id
  end

  def test_body_as_generated_model
    client, transport, = client_with([200, { status: "success", data: { id: "o" } }])
    body = Roamify::CreateEsimOrderRequest.new(
      items: [Roamify::OrderItemInput.new(package_id: "p", quantity: 2)], reference_id: "r-1"
    )
    client.orders.create(body)
    assert_equal({ "items" => [{ "packageId" => "p", "quantity" => 2 }], "referenceId" => "r-1" },
                 JSON.parse(transport.requests.first.body))
  end

  def test_apply_returns_data_as_plain_json
    client, = client_with([200, { status: "success", data: { id: "e1", iccid: "8988" } }],
                          [200, { status: "success", data: [{ id: "e1" }, { id: "e2" }] }])
    assert_equal "8988", client.esims.provision({ esimId: "e1" }).data["iccid"]
    assert_equal 2, client.esims.provision({ referenceId: "r" }).data.size
  end

  def test_usage_needs_iccid
    client, = client_with([200, {}])
    assert_raises(ArgumentError) { client.esims.get_usage }
    assert_raises(ArgumentError) { client.esims.list_packages(nope: 1) }
  end

  def test_malformed_success_body
    client, = client_with([200, "not json"])
    error = assert_raises(Roamify::Error) { client.balance.get }
    assert_equal 200, error.status
    assert_match(/could not decode/, error.message)
  end
end

class ErrorsTest < Minitest::Test
  include ClientHelpers

  def test_message_and_status_failed
    client, = client_with([404, { message: "API key not found, please make sure you have provided a valid API key",
                                  status: "failed" }, { "X-Request-Id" => "abc" }])
    error = assert_raises(Roamify::Error) { client.balance.get }
    assert_equal 404, error.status
    assert_match(/\AAPI key not found/, error.message)
    assert_nil error.code
    assert_equal "failed", error.body["status"]
    assert_equal "abc", error.headers["x-request-id"]
    assert_kind_of StandardError, error
  end

  def test_refund_error_with_code
    client, = client_with([422, { message: "The eSIM cannot be refunded", status: "failed", code: "REFUND_NOT_ELIGIBLE",
                                  reasons: [{ code: "ESIM_ALREADY_REFUNDED", message: "Already refunded" }] }])
    error = assert_raises(Roamify::Error) { client.refunds.create({ productType: "esim", reason: "OTHER" }) }
    assert_equal 422, error.status
    assert_equal "REFUND_NOT_ELIGIBLE", error.code
    assert_equal "The eSIM cannot be refunded", error.message
    assert_equal "ESIM_ALREADY_REFUNDED", error.body["reasons"].first["code"]
    assert_includes error.inspect, "REFUND_NOT_ELIGIBLE"
  end

  def test_validation_error
    client, = client_with([400, { error: "\"packageId\" is required" }])
    error = assert_raises(Roamify::Error) { client.vouchers.create({}) }
    assert_equal 400, error.status
    assert_equal "\"packageId\" is required", error.message
    assert_nil error.code
  end

  def test_instant_order_recovery_in_body
    client, = client_with([400, { message: "Package requires a travel date", status: "failed",
                                  recovery: { orderId: "o-1", referenceId: "r-1", hint: "apply with startDate" } }])
    error = assert_raises(Roamify::Error) { client.orders.create_instant(items: [{ packageId: "p", quantity: 1 }]) }
    assert_equal "o-1", error.body["recovery"]["orderId"]
  end

  def test_text_body_uses_http_reason
    client, = client_with([502, "<html>Bad Gateway</html>"])
    error = assert_raises(Roamify::Error) { client.balance.get }
    assert_equal 502, error.status
    assert_equal "Bad Gateway", error.message
    assert_equal "<html>Bad Gateway</html>", error.body
  end

  def test_network_error
    client, = client_with(Errno::ECONNREFUSED.new("connect(2)"))
    error = assert_raises(Roamify::Error) { client.balance.get }
    assert_nil error.status
    assert_instance_of Errno::ECONNREFUSED, error.cause
    assert_match(/ECONNREFUSED/, error.message)
  end
end

class NamedErrorsTest < Minitest::Test
  include ClientHelpers

  NAMED = [Roamify::BadRequestError, Roamify::AuthenticationError, Roamify::PermissionDeniedError,
           Roamify::NotFoundError, Roamify::ConflictError, Roamify::UnprocessableEntityError, Roamify::RateLimitError,
           Roamify::InternalServerError, Roamify::APIConnectionError, Roamify::APITimeoutError].freeze

  CASES = [
    [400, { error: "\"packageId\" is required" }, Roamify::BadRequestError],
    [401, { message: "Unauthorized", status: "failed" }, Roamify::AuthenticationError],
    [404, { message: "API key not found, please make sure you have provided a valid API key", status: "failed" },
     Roamify::AuthenticationError],
    [404, { message: "api KEY Not Found", status: "failed" }, Roamify::AuthenticationError],
    [404, { message: "Invalid credentials", status: "failed", code: "API_KEY_NOT_FOUND" }, Roamify::AuthenticationError],
    [403, { message: "Forbidden", status: "failed" }, Roamify::PermissionDeniedError],
    [404, { message: "Order not found", status: "failed" }, Roamify::NotFoundError],
    [409, { message: "Duplicate referenceId", status: "failed" }, Roamify::ConflictError],
    [422, { message: "The eSIM cannot be refunded", status: "failed", code: "REFUND_NOT_ELIGIBLE" },
     Roamify::UnprocessableEntityError],
    [429, { message: "rate limited", status: "failed" }, Roamify::RateLimitError],
    [500, { error: "boom" }, Roamify::InternalServerError],
    [502, "<html>Bad Gateway</html>", Roamify::InternalServerError],
    [503, { message: "unavailable", status: "failed" }, Roamify::InternalServerError],
    [418, { message: "I'm a teapot", status: "failed" }, Roamify::Error],
    [405, { message: "Method not allowed", status: "failed" }, Roamify::Error]
  ].freeze

  def test_each_status_raises_its_named_error
    CASES.each do |status, body, expected|
      client, = client_with([status, body])
      error = assert_raises(Roamify::Error) { client.balance.get }
      assert_instance_of expected, error, "#{status} #{body.inspect}"
      assert_equal status, error.status
      assert_kind_of Roamify::Error, error
      (NAMED - [expected]).each do |other|
        refute_kind_of other, error, "#{status} #{body.inspect} is also #{other}"
      end
    end
  end

  def test_named_error_keeps_every_attribute
    client, = client_with([422, { message: "The eSIM cannot be refunded", status: "failed", code: "REFUND_NOT_ELIGIBLE" },
                           { "X-Request-Id" => "abc" }])
    error = assert_raises(Roamify::UnprocessableEntityError) { client.refunds.create({ productType: "esim", reason: "OTHER" }) }
    assert_equal 422, error.status
    assert_equal "REFUND_NOT_ELIGIBLE", error.code
    assert_equal "The eSIM cannot be refunded", error.message
    assert_equal "failed", error.body["status"]
    assert_equal "abc", error.headers["x-request-id"]
    assert_includes error.inspect, "Roamify::UnprocessableEntityError"
  end

  def test_every_named_error_is_the_base_error
    NAMED.each do |klass|
      assert_operator klass, :<, Roamify::Error
      assert_operator klass, :<, StandardError
      error = klass.new("m", status: 404, code: "C", body: { "a" => 1 }, headers: { "x" => "y" })
      assert_equal [404, "C", { "a" => 1 }, { "x" => "y" }, "m"],
                   [error.status, error.code, error.body, error.headers, error.message]
    end
    assert_operator Roamify::APITimeoutError, :<, Roamify::APIConnectionError
  end

  def test_rescue_base_catches_named
    client, = client_with([404, { message: "Order not found", status: "failed" }])
    rescued = begin
      client.balance.get
    rescue Roamify::Error => e
      e
    end
    assert_instance_of Roamify::NotFoundError, rescued
  end

  def test_network_error_is_a_connection_error
    client, = client_with(Errno::ECONNREFUSED.new("connect(2)"))
    error = assert_raises(Roamify::APIConnectionError) { client.balance.get }
    assert_instance_of Roamify::APIConnectionError, error
    assert_nil error.status
    assert_instance_of Errno::ECONNREFUSED, error.cause
  end

  def test_timeout_is_a_timeout_and_a_connection_error
    [Net::ReadTimeout.new, Net::OpenTimeout.new("open"), Timeout::Error.new("t"), Errno::ETIMEDOUT.new].each do |raised|
      client, = client_with(raised)
      error = assert_raises(Roamify::APITimeoutError) { client.balance.get }
      assert_kind_of Roamify::APIConnectionError, error
      assert_kind_of Roamify::Error, error
      assert_nil error.status
      assert_same raised, error.cause
    end
  end

  def test_decode_failure_on_success_is_the_base_error
    client, = client_with([200, "[1, 2]"])
    error = assert_raises(Roamify::Error) { client.balance.get }
    assert_instance_of Roamify::Error, error
  end
end

class RetriesTest < Minitest::Test
  include ClientHelpers

  BALANCE = { status: "success", data: { balance: 12.5, currency: "USD" } }.freeze
  ORDER = { status: "success", data: { id: "o-1" } }.freeze
  BODY = { items: [{ packageId: "p", quantity: 1 }], referenceId: "ref-1" }.freeze

  def test_429_then_200_on_post
    client, transport, waits = client_with([429, { message: "rate limited" }], [200, ORDER], max_retries: 2)
    assert_equal "o-1", client.orders.create(BODY).data.id
    assert_equal 2, transport.requests.size
    assert_equal [0.25], waits # full jitter: 0.5 x 500 ms
  end

  def test_503_then_200_on_get
    client, transport, waits = client_with([503, {}], [503, {}], [200, BALANCE], max_retries: 3)
    assert_in_delta 12.5, client.balance.get.data.balance
    assert_equal 3, transport.requests.size
    assert_equal [0.25, 0.5], waits
  end

  def test_503_on_post_is_not_retried
    client, transport, = client_with([503, {}], [200, ORDER], max_retries: 3)
    assert_equal 503, assert_raises(Roamify::Error) { client.orders.create(BODY) }.status
    assert_equal 1, transport.requests.size
  end

  def test_500_on_put_is_not_retried
    client, transport, = client_with([500, { error: "boom" }], [200, {}], max_retries: 3)
    assert_equal "boom", assert_raises(Roamify::Error) { client.vouchers.revoke("v-1") }.message
    assert_equal 1, transport.requests.size
  end

  def test_4xx_is_not_retried
    client, transport, = client_with([404, {}], [200, BALANCE], max_retries: 3)
    assert_raises(Roamify::Error) { client.balance.get }
    assert_equal 1, transport.requests.size
  end

  def test_network_error_retried_only_for_get
    client, transport, = client_with(Errno::ECONNRESET.new, [200, BALANCE], max_retries: 2)
    client.balance.get
    assert_equal 2, transport.requests.size

    client, transport, = client_with(Errno::ECONNRESET.new, [200, ORDER], max_retries: 2)
    assert_nil assert_raises(Roamify::Error) { client.orders.create(BODY) }.status
    assert_equal 1, transport.requests.size
  end

  def test_retry_after_seconds_is_honoured_and_capped
    client, _, waits = client_with([429, {}, { "Retry-After" => "2" }], [429, {}, { "Retry-After" => "120" }],
                                   [200, BALANCE], max_retries: 5)
    client.balance.get
    assert_equal [2.0, 30.0], waits
  end

  def test_retry_after_http_date
    now = Time.utc(2026, 12, 15, 10, 0, 0)
    client, _, waits = client_with([503, {}, { "Retry-After" => (now + 3).httpdate }], [200, BALANCE], max_retries: 1)
    client.retry_policy.now = -> { now }
    client.balance.get
    assert_equal [3.0], waits
  end

  def test_max_retries_zero_means_one_attempt
    client, transport, waits = client_with([503, {}], [200, BALANCE])
    assert_raises(Roamify::Error) { client.balance.get }
    assert_equal 1, transport.requests.size
    assert_empty waits

    client, transport, = client_with([429, {}], [200, ORDER], max_retries: 0)
    assert_raises(Roamify::Error) { client.orders.create(BODY) }
    assert_equal 1, transport.requests.size
  end

  def test_retries_stop_at_max_retries
    client, transport, = client_with([503, {}], max_retries: 2)
    assert_equal 503, assert_raises(Roamify::Error) { client.balance.get }.status
    assert_equal 3, transport.requests.size
  end

  def test_backoff_is_capped_at_30_seconds
    policy = Roamify::RetryPolicy.new(1)
    policy.random = -> { 0.999999 }
    assert_in_delta 0.5, policy.delay(1, {}), 0.001
    assert_in_delta 30.0, policy.delay(20, {}), 0.001
  end
end
