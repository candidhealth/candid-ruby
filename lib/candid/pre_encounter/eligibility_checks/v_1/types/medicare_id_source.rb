# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          module MedicareIdSource
            extend Candid::Internal::Types::Enum

            PLAN_INFORMATION_HIC_NUMBER = "PLAN_INFORMATION_HIC_NUMBER"
            BENEFITS_HIC_NUMBER = "BENEFITS_HIC_NUMBER"
            BENEFITS_INSURANCE_POLICY_NUMBER = "BENEFITS_INSURANCE_POLICY_NUMBER"
            BENEFITS_MEMBER_ID = "BENEFITS_MEMBER_ID"
            BENEFITS_POLICY_NUMBER = "BENEFITS_POLICY_NUMBER"
            BENEFITS_RELATED_ENTITY_IDENTIFICATION_VALUE = "BENEFITS_RELATED_ENTITY_IDENTIFICATION_VALUE"
            PLAN_INFORMATION_PRIOR_ID_NUMBER = "PLAN_INFORMATION_PRIOR_ID_NUMBER"
          end
        end
      end
    end
  end
end
