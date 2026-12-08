# frozen_string_literal: true

module Candid
  module Superbills
    module V1
      module Types
        class CreateSuperbillRequest < Internal::Types::Model
          field :patient_external_id, -> { String }, optional: false, nullable: false
          field :date_range_min, -> { String }, optional: false, nullable: false
          field :date_range_max, -> { String }, optional: false, nullable: false
          field :pay_to_address, -> { Candid::Commons::Types::StreetAddressShortZip }, optional: true, nullable: false
          field :output_format, -> { Candid::Superbills::V1::Types::SuperbillOutputFormat }, optional: true, nullable: false
          field :include_merged_patient_data, -> { Internal::Types::Boolean }, optional: true, nullable: false
          field :include_unfinalized_claim_financials, -> { Internal::Types::Boolean }, optional: true, nullable: false
          field :include_transaction_detail, -> { Internal::Types::Boolean }, optional: true, nullable: false
        end
      end
    end
  end
end
