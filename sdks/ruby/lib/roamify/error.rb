# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore).
module Roamify
  # The one error every failed call raises.
  #
  # For an answer from the API, +status+ is the HTTP status and +body+ the parsed JSON body (or the raw text when it is
  # not JSON). The API sends three error forms, all read into the same fields:
  #
  # * <tt>{"message": "...", "status": "failed"}</tt> (most errors),
  # * <tt>{"message": "...", "status": "failed", "code": "REFUND_NOT_ELIGIBLE", ...}</tt> (refund endpoints),
  # * <tt>{"error": "..."}</tt> (validation errors and unexpected 500s).
  #
  # An unknown access token answers 404 ("API key not found"). The instant order's 400 carries a "recovery" object in
  # +body+. When no answer arrived (network error, timeout), +status+ is nil and +cause+ is the original exception.
  class Error < StandardError
    # @return [Integer, nil] the HTTP status, or nil when no answer arrived
    attr_reader :status
    # @return [String, nil] the machine-readable "code" of the body (refund endpoints), or nil
    attr_reader :code
    # @return [Hash, Array, String, nil] the parsed JSON body, the raw text when it is not JSON, or nil
    attr_reader :body
    # @return [Hash{String => String}] the response headers (lower-case names); empty when no answer arrived
    attr_reader :headers

    # @param message [String] the body's "message", else its "error", else the HTTP reason
    def initialize(message, status: nil, code: nil, body: nil, headers: nil)
      super(message)
      @status = status
      @code = code
      @body = body
      @headers = headers || {}
    end

    def inspect
      "#<#{self.class.name} status=#{status.inspect} code=#{code.inspect} message=#{message.inspect}>"
    end
  end
end
