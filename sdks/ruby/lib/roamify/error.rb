# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore).
require "timeout"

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
  #
  # The error actually raised is one of the named subclasses below, chosen by status, so a caller can rescue one case
  # without reading +status+ (rescue Roamify::NotFoundError). Every one is still a Roamify::Error with the same
  # attributes. Any status without a named error raises Roamify::Error itself.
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

    # The class to raise for an answer from the API: a named subclass, or Roamify::Error itself when the status has
    # none. A 404 for an unknown access token (code API_KEY_NOT_FOUND, or a message that contains "api key not found"
    # in any case) is an AuthenticationError.
    #
    # @return [Class<Roamify::Error>]
    def self.class_for(status, code: nil, message: nil)
      case status
      when 400 then BadRequestError
      when 401 then AuthenticationError
      when 403 then PermissionDeniedError
      when 404
        if code.to_s == "API_KEY_NOT_FOUND" || message.to_s.downcase.include?("api key not found")
          AuthenticationError
        else
          NotFoundError
        end
      when 409 then ConflictError
      when 422 then UnprocessableEntityError
      when 429 then RateLimitError
      when Integer then status >= 500 ? InternalServerError : Error
      else Error
      end
    end

    # The class to raise when no answer arrived because +exception+ was raised: APITimeoutError for a timeout,
    # APIConnectionError otherwise.
    #
    # @return [Class<Roamify::APIConnectionError>]
    def self.class_for_exception(exception)
      timeout = exception.is_a?(Timeout::Error) || exception.is_a?(Errno::ETIMEDOUT)
      timeout ||= exception.is_a?(IO::TimeoutError) if defined?(IO::TimeoutError)
      timeout ? APITimeoutError : APIConnectionError
    end
  end

  # 400: the request was invalid (validation errors; the instant order's 400 carries +body+["recovery"]).
  class BadRequestError < Error; end

  # 401, or a 404 for an unknown access token ("API key not found").
  class AuthenticationError < Error; end

  # 403.
  class PermissionDeniedError < Error; end

  # Any other 404.
  class NotFoundError < Error; end

  # 409.
  class ConflictError < Error; end

  # 422 (for example a refund with code REFUND_NOT_ELIGIBLE).
  class UnprocessableEntityError < Error; end

  # 429.
  class RateLimitError < Error; end

  # 500 and above.
  class InternalServerError < Error; end

  # No answer arrived (network error); +status+ is nil and +cause+ is the original exception.
  class APIConnectionError < Error; end

  # The request timed out; also an APIConnectionError.
  class APITimeoutError < APIConnectionError; end
end
