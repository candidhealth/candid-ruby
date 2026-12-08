# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class ConditionInformationNewOptional < Internal::Types::Model
          field :condition_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::ConditionInformationCodeQualifier }, optional: true, nullable: false
          field :condition_code, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
