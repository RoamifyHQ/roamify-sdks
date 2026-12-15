# frozen_string_literal: true

require "test_helper"

# Every entry of spec/names.json must call the right method and path. The table and the spec are read from the
# repository (../../spec), so an operation added to names.json fails here until its method exists.
class RoutesTest < Minitest::Test
  SPEC_DIR = File.expand_path("../../../spec", __dir__)
  NAMES = JSON.parse(File.read(File.join(SPEC_DIR, "names.json")))["resources"]
  SPEC = JSON.parse(File.read(File.join(SPEC_DIR, "openapi.json")))
  OPERATIONS = SPEC["paths"].each_with_object({}) do |(path, methods), out|
    methods.each do |verb, op|
      next unless %w[get post put delete patch].include?(verb)

      out[op["operationId"]] = { verb: verb.to_sym, path: path, params: op["parameters"] || [], body: op.key?("requestBody") }
    end
  end

  PATH_VALUE = "id/with space?&é"
  QUERY_SAMPLES = {
    "string" => ["a b&c=d/é", "a b&c=d/é"],
    "integer" => [7, "7"],
    "number" => [1.5, "1.5"],
    "boolean" => [true, "true"]
  }.freeze

  def self.snake(name)
    name.gsub(/(?<=[a-z0-9])([A-Z])/) { "_#{Regexp.last_match(1)}" }.downcase
  end

  def snake(name)
    self.class.snake(name)
  end

  def test_names_table_and_spec_agree
    listed = NAMES.values.flat_map(&:values)
    assert_equal listed.sort, OPERATIONS.keys.sort
    assert_equal listed.uniq.size, listed.size
  end

  def test_each_resource_has_exactly_the_listed_methods
    client = Roamify::Client.new(api_key: "k", transport: FakeTransport.new)
    NAMES.each do |resource, methods|
      object = client.public_send(snake(resource))
      assert_equal methods.keys.map { |m| snake(m).to_sym }.sort, object.class.operations.keys.sort, resource
    end
  end

  NAMES.each do |resource, methods|
    methods.each do |method, operation_id|
      define_method("test_route_#{snake(resource)}_#{snake(method)}") do
        check_route(resource, method, operation_id)
      end
    end
  end

  private

  def check_route(resource, method, operation_id)
    op = OPERATIONS.fetch(operation_id)
    transport = FakeTransport.new([200, { status: "success" }])
    client = Roamify::Client.new(api_key: "route-key", base_url: "http://roamify.test", transport: transport)
    target = client.public_send(snake(resource))
    ruby_method = snake(method)
    assert_respond_to target, ruby_method

    path_params = op[:params].select { |p| p["in"] == "path" }
    query_params = op[:params].select { |p| p["in"] == "query" }
    args = path_params.map { PATH_VALUE }
    args << { sample: "body" } if op[:body]
    kwargs = {}
    expected_query = {}
    query_params.each do |param|
      type = param.dig("schema", "type") || "string"
      sent, wire = QUERY_SAMPLES.fetch(type)
      kwargs[snake(param["name"]).to_sym] = sent
      expected_query[param["name"]] = wire
    end

    target.public_send(ruby_method, *args, **kwargs)

    assert_equal 1, transport.requests.size
    request = transport.requests.first
    assert_equal op[:verb], request.method
    uri = URI.parse(request.url)
    expected_path = path_params.reduce(op[:path]) do |path, param|
      path.sub("{#{param['name']}}", "id%2Fwith%20space%3F%26%C3%A9")
    end
    assert_equal expected_path, uri.path
    actual_query = URI.decode_www_form(uri.query.to_s).to_h
    assert_equal expected_query, actual_query.transform_values { |v| v.dup.force_encoding("UTF-8") }
    if op[:body]
      assert_equal({ "sample" => "body" }, JSON.parse(request.body))
      assert_equal "application/json", request.headers["Content-Type"]
    else
      assert_nil request.body
    end
    assert_equal "Bearer route-key", request.headers["Authorization"]
  end
end
