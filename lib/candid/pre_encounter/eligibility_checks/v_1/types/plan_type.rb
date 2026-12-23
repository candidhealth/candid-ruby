# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          module PlanType
            extend Candid::Internal::Types::Enum

            STATE_MEDICAID = "STATE_MEDICAID"
            MEDICAID_MANAGED_CARE = "MEDICAID_MANAGED_CARE"
            MEDICARE = "MEDICARE"
            MEDICARE_ADVANTAGE = "MEDICARE_ADVANTAGE"
            MEDICARE_SUPPLEMENT = "MEDICARE_SUPPLEMENT"
            COMMERCIAL = "COMMERCIAL"
            MILITARY = "MILITARY"
            PACE = "PACE"
            PART_D_ONLY = "PART_D_ONLY"
          end
        end
      end
    end
  end
end
