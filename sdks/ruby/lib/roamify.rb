# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore). Entry point of the roamify gem.
#
#   require "roamify"
#   client = Roamify::Client.new # reads ROAMIFY_API_KEY
#   packages = client.esims.list_packages(country_code: "JP")

require "date"
require "json"
require "time"

require "roamify/version"
require "roamify/api_model_base"
# Generated models (lib/roamify/models). They refer to each other lazily, so the order does not matter.
Dir[File.join(__dir__, "roamify", "models", "*.rb")].sort.each { |file| require file }

require "roamify/error"
require "roamify/webhooks"
require "roamify/retry_policy"
require "roamify/transport"
require "roamify/resources"
require "roamify/client"
