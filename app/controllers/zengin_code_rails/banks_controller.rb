# frozen_string_literal: true

module ZenginCodeRails
  class BanksController < ApplicationController # :nodoc:
    def index
      banks_by_code = ZenginCode::Bank.all
      @banks = banks_by_code.except(*ZenginCodeRails.excluded_bank_codes).values.sort_by(&:code)
    end
  end
end
