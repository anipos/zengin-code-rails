# frozen_string_literal: true

require "rails_helper"

RSpec.describe "banks api" do
  describe "index" do
    it "returns 200 ok" do
      get "/zengin_code_rails/banks.json"

      expect(response).to have_http_status(:ok)
    end

    it "contains banks key" do
      get "/zengin_code_rails/banks.json"
      json = response.parsed_body

      expect(json).to include("banks")
    end

    it "returns all banks" do
      get "/zengin_code_rails/banks.json"
      banks = response.parsed_body["banks"]

      expect(banks.size).to eq(ZenginCode::Bank.all.size)
    end

    it "omits configured bank codes from the list" do
      bank_codes = ZenginCode::Bank.all.keys.sort
      excluded_bank_codes = bank_codes.first(2)
      allow(ZenginCodeRails).to receive(:excluded_bank_codes).and_return(excluded_bank_codes)

      get "/zengin_code_rails/banks.json"

      expect(response.parsed_body.fetch("banks").pluck("code")).to eq(bank_codes.drop(2))
    end

    it "returns all bank attributes" do
      get "/zengin_code_rails/banks.json"
      bank = response.parsed_body["banks"].sample

      expect(bank).to include("code", "name", "kana", "hira", "roma")
    end

    it "caches view fragments", :perform_caching do
      allow(Rails.cache).to receive(:write).and_call_original

      get "/zengin_code_rails/banks.json"

      expect(Rails.cache).
        to have_received(:write).exactly(ZenginCode::Bank.all.size + 1).times
    end
  end
end
