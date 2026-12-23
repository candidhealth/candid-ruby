# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          module OtherCoverageKind
            extend Candid::Internal::Types::Enum

            MEDICARE_PART_A = "MEDICARE_PART_A"
            MEDICARE_PART_B = "MEDICARE_PART_B"
            MEDICARE = "MEDICARE"
            MEDICARE_ADVANTAGE = "MEDICARE_ADVANTAGE"
            QUALIFIED_MEDICARE_BENEFICIARY = "QUALIFIED_MEDICARE_BENEFICIARY"
            LIABILITY = "LIABILITY"
            COMMERCIAL = "COMMERCIAL"
            MEDICAID = "MEDICAID"
            OTHER_PAYER = "OTHER_PAYER"
          end
        end
      end
    end
  end
end
