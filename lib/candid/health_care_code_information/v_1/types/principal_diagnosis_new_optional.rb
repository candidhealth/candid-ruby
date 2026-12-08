# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class PrincipalDiagnosisNewOptional < Internal::Types::Model
          field :principal_diagnosis_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::PrincipalDiagnosisCodeQualifier }, optional: true, nullable: false
          field :primary_diagnosis_code, -> { String }, optional: true, nullable: false
          field :present_on_admission_indicator, -> { Candid::HealthCareCodeInformation::V1::Types::PresentOnAdmissionIndicatorCode }, optional: true, nullable: false
        end
      end
    end
  end
end
