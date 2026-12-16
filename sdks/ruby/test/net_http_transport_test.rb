# frozen_string_literal: true

require "test_helper"
require "socket"

# The default transport against a tiny local HTTP server (standard library sockets only; no Roamify host).
class NetHttpTransportTest < Minitest::Test
  def setup
    @server = TCPServer.new("127.0.0.1", 0)
    @port = @server.addr[1]
    @received = Queue.new
  end

  def teardown
    @server.close unless @server.closed?
    @thread&.kill
  end

  # Serves one request with the given status, body and delay, and pushes the raw request to @received.
  def serve(status, body, delay: 0)
    @thread = Thread.new do
      socket = @server.accept
      head = +""
      while (line = socket.gets) && line != "\r\n"
        head << line
      end
      length = head[/^content-length:\s*(\d+)/i, 1].to_i
      request_body = length.positive? ? socket.read(length) : ""
      @received << [head, request_body]
      sleep delay
      socket.write("HTTP/1.1 #{status} Whatever\r\nContent-Type: application/json\r\nX-Test: yes\r\n" \
                   "Content-Length: #{body.bytesize}\r\nConnection: close\r\n\r\n#{body}")
      socket.close
    rescue IOError, SystemCallError
      nil
    end
  end

  def client(**options)
    Roamify::Client.new(api_key: "local-key", base_url: "http://127.0.0.1:#{@port}", **options)
  end

  def test_get_with_query_and_headers
    serve(200, '{"status":"success","data":{"balance":7.25,"currency":"USD"},"extra":1}')
    result = client.esims.list_countries(geography: "local")
    head, = @received.pop
    assert_match(%r{\AGET /api/esim/countries\?geography=local HTTP/1.1}, head)
    assert_match(/^Authorization: Bearer local-key\r$/i, head)
    assert_match(%r{^User-Agent: roamify-ruby/#{Regexp.escape(Roamify::VERSION)}\r$}i, head)
    assert_instance_of Roamify::EsimCountriesResponse, result
  end

  def test_post_body_and_error_answer
    serve(409, '{"message":"Duplicate referenceId","status":"failed"}')
    error = assert_raises(Roamify::Error) { client.orders.create(items: [{ packageId: "p", quantity: 1 }], referenceId: "r") }
    head, body = @received.pop
    assert_match(%r{\APOST /api/esim/order HTTP/1.1}, head)
    assert_match(%r{^Content-Type: application/json\r$}i, head)
    assert_equal({ "items" => [{ "packageId" => "p", "quantity" => 1 }], "referenceId" => "r" }, JSON.parse(body))
    assert_instance_of Roamify::ConflictError, error
    assert_equal 409, error.status
    assert_equal "Duplicate referenceId", error.message
    assert_equal "yes", error.headers["x-test"]
  end

  def test_connection_refused_is_a_network_error
    @server.close
    error = assert_raises(Roamify::APIConnectionError) { client.balance.get }
    refute_kind_of Roamify::APITimeoutError, error
    assert_nil error.status
    assert_kind_of SystemCallError, error.cause
  end

  def test_read_timeout_is_a_network_error
    serve(200, "{}", delay: 2)
    error = assert_raises(Roamify::APITimeoutError) { client(timeout: 0.2).balance.get }
    assert_kind_of Roamify::APIConnectionError, error
    assert_nil error.status
    assert_kind_of Timeout::Error, error.cause
  end
end
