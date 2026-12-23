# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          class MedicaidFields < Internal::Types::Model
            field :eligibility_category, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicaidEligibilityCategoryDetails }, optional: true, nullable: false
            field :is_expansion_adult, -> { Internal::Types::Boolean }, optional: true, nullable: false
            field :is_dual_eligible, -> { Internal::Types::Boolean }, optional: true, nullable: false
            field :is_qmb, -> { Internal::Types::Boolean }, optional: true, nullable: false
            field :renewal_date, -> { String }, optional: true, nullable: false
            field :renewal_date_source, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicaidRenewalDateSource }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
