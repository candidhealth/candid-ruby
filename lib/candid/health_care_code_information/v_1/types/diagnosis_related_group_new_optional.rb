# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class DiagnosisRelatedGroupNewOptional < Internal::Types::Model
          field :diagnosis_related_group_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::DiagnosisRelatedGroupCodeQualifier }, optional: true, nullable: false
          field :diagnosis_related_group_code, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
