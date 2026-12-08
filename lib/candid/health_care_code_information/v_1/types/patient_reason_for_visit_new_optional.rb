# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class PatientReasonForVisitNewOptional < Internal::Types::Model
          field :patient_reason_for_visit_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::PatientReasonForVisitCodeQualifier }, optional: true, nullable: false
          field :patient_reason_for_visit, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
