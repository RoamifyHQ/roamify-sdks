# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "roamify"
require "minitest/autorun"

# A transport that records requests and answers from a list (the last answer repeats). An answer that is an
# Exception is raised, as a network error would be.
class FakeTransport
  attr_reader :requests

  def initialize(*answers)
    @answers = answers.empty? ? [[200, {}]] : answers
    @requests = []
  end

  def call(request)
    @requests << request
    answer = @answers[[@requests.size - 1, @answers.size - 1].min]
    raise answer if answer.is_a?(Exception)

    status, body, headers = answer
    text = body.is_a?(String) ? body : JSON.generate(body)
    Roamify::Response.new(status: status, body: text, headers: { "content-type" => "application/json" }.merge(headers || {}))
  end
end

module ClientHelpers
  # A client on the fake transport whose retry waits are recorded instead of slept.
  def client_with(*answers, **options)
    transport = FakeTransport.new(*answers)
    client = Roamify::Client.new(api_key: "test-key", transport: transport, **options)
    waits = []
    client.retry_policy.sleeper = ->(seconds) { waits << seconds }
    client.retry_policy.random = -> { 0.5 }
    [client, transport, waits]
  end
end
