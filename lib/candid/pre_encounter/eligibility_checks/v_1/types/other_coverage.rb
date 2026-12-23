# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          # Another coverage the payer reported on a code R (other or additional payer) benefit line.
          class OtherCoverage < Internal::Types::Model
            field :kind, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::OtherCoverageKind }, optional: false, nullable: false
            field :payer_order, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::OtherCoveragePayerOrder }, optional: false, nullable: false
            field :insurance_type_code, -> { String }, optional: true, nullable: false
            field :entity_name, -> { String }, optional: true, nullable: false
            field :entity_role, -> { String }, optional: true, nullable: false
            field :entity_identification, -> { String }, optional: true, nullable: false
            field :entity_identification_value, -> { String }, optional: true, nullable: false
            field :service_type_codes, -> { Internal::Types::Array[String] }, optional: true, nullable: false
            field :policy_number, -> { String }, optional: true, nullable: false
            field :member_id, -> { String }, optional: true, nullable: false
            field :start_date, -> { String }, optional: true, nullable: false
            field :end_date, -> { String }, optional: true, nullable: false
            field :notes, -> { Internal::Types::Array[String] }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
