# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          # An object representing the data for an MBI lookup response.
          class MbiLookupResponse < Internal::Types::Model
            field :mbi, -> { String }, optional: true, nullable: false
            field :part_a_status, -> { String }, optional: true, nullable: false
            field :part_a_effective_date, -> { String }, optional: true, nullable: false
            field :part_b_status, -> { String }, optional: true, nullable: false
            field :part_b_effective_date, -> { String }, optional: true, nullable: false
            field :medicare_advantage_plan, -> { String }, optional: true, nullable: false
            field :errors, -> { Internal::Types::Array[Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityCheckErrorDetails] }, optional: true, nullable: false
            field :raw_response, -> { Object }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
