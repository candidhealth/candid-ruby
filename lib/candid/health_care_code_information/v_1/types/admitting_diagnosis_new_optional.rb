# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class AdmittingDiagnosisNewOptional < Internal::Types::Model
          field :admitting_diagnosis_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::AdmittingDiagnosisCodeQualifier }, optional: true, nullable: false
          field :admitting_diagnosis_code, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
