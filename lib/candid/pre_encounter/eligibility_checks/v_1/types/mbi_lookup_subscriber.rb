# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          # Demographic information used to look up the patient's Medicare Beneficiary Identifier (MBI).
          # You must provide either ssn or address.state. Providing ssn generally yields a higher match rate.
          class MbiLookupSubscriber < Internal::Types::Model
            field :first_name, -> { String }, optional: false, nullable: false
            field :last_name, -> { String }, optional: false, nullable: false
            field :date_of_birth, -> { String }, optional: false, nullable: false
            field :ssn, -> { String }, optional: true, nullable: false
            field :address, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MbiLookupAddress }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
