# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          class MedicaidEligibilityCategoryDetails < Internal::Types::Model
            field :category, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicaidEligibilityCategory }, optional: false, nullable: false
            field :raw_text, -> { String }, optional: false, nullable: false
            field :source, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicaidEligibilityCategorySource }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
