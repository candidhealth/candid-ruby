# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          class ParsedResponse < Internal::Types::Model
            field :eligibility_status, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityStatus }, optional: false, nullable: false
            field :plan_metadata, -> { Candid::PreEncounter::Coverages::V1::Types::PlanMetadata }, optional: true, nullable: false
            field :benefits, -> { Candid::PreEncounter::Coverages::V1::Types::CoverageBenefits }, optional: true, nullable: false
            field :other_coverages, -> { Internal::Types::Array[Candid::PreEncounter::EligibilityChecks::V1::Types::OtherCoverage] }, optional: true, nullable: false
            field :medicaid_fields, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicaidFields }, optional: true, nullable: false
            field :medicare_id, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicareId }, optional: true, nullable: false
            field :plan_type, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::PlanType }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
