# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore).
require "net/http"
require "uri"

module Roamify
  # One HTTP request as the client hands it to a transport.
  # +method+ is :get, :post or :put; +headers+ is a Hash of String => String; +body+ is a String or nil;
  # +timeout+ is in seconds (nil for none).
  Request = Struct.new(:method, :url, :headers, :body, :timeout, keyword_init: true)

  # One HTTP answer as a transport returns it. +headers+ is a Hash with lower-case names; +reason+ is the
  # reason phrase, when the transport knows it.
  Response = Struct.new(:status, :headers, :body, :reason, keyword_init: true)

  # The default transport: Net::HTTP from the standard library, one connection per request. It honours
  # http_proxy/https_proxy from the environment, as Net::HTTP does.
  #
  # Any object with +call(request) -> Roamify::Response+ can replace it (+transport:+ option of Client), for a
  # connection pool, instrumentation or tests. A transport raises on a network error; the client turns that
  # into a Roamify::Error with a nil status.
  class NetHttpTransport
    METHODS = { get: Net::HTTP::Get, post: Net::HTTP::Post, put: Net::HTTP::Put, delete: Net::HTTP::Delete }.freeze

    def call(request)
      uri = URI.parse(request.url)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      if request.timeout
        http.open_timeout = request.timeout
        http.read_timeout = request.timeout
        http.write_timeout = request.timeout
        http.ssl_timeout = request.timeout if http.use_ssl?
      end
      net_request = METHODS.fetch(request.method).new(uri.request_uri)
      request.headers.each { |name, value| net_request[name] = value }
      net_request.body = request.body if request.body
      net_response = http.start { |connection| connection.request(net_request) }
      headers = {}
      net_response.each_header { |name, value| headers[name.downcase] = value }
      Response.new(status: net_response.code.to_i, headers: headers, body: net_response.body.to_s.dup.force_encoding(Encoding::UTF_8),
                   reason: net_response.message)
    end
  end
end
