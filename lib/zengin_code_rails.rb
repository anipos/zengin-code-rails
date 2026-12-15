# frozen_string_literal: true

require "zengin_code"

require "active_model"
require "action_view"
require "rails"

# Make sure to require jbuilder after rails.
require "jbuilder"

require "zengin_code_rails/engine"
require "zengin_code_rails/zengin_code_monkey_patch"

module ZenginCodeRails # :nodoc:
  mattr_accessor :excluded_bank_codes, default: [].freeze # Bank codes as strings. An empty array includes all banks.
end
