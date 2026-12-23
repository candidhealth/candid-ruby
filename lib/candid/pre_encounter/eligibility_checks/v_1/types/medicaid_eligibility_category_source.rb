# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          module MedicaidEligibilityCategorySource
            extend Candid::Internal::Types::Enum

            PLAN_INFORMATION = "PLAN_INFORMATION"
            BENEFITS_ADDITIONAL_INFORMATION = "BENEFITS_ADDITIONAL_INFORMATION"
            PLAN_NAME = "PLAN_NAME"
          end
        end
      end
    end
  end
end
