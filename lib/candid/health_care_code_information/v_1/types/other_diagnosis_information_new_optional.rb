# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class OtherDiagnosisInformationNewOptional < Internal::Types::Model
          field :other_diagnosis_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::OtherDiagnosisInformationCodeQualifier }, optional: true, nullable: false
          field :other_diagnosis, -> { String }, optional: true, nullable: false
          field :present_on_admission_indicator, -> { Candid::HealthCareCodeInformation::V1::Types::PresentOnAdmissionIndicatorCode }, optional: true, nullable: false
        end
      end
    end
  end
end
