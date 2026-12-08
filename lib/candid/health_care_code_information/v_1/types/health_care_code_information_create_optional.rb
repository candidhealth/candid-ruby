# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        # Fully optional variant of HealthCareCodeInformationCreate for use in claim preview data.
        class HealthCareCodeInformationCreateOptional < Internal::Types::Model
          field :principal_diagnosis, -> { Candid::HealthCareCodeInformation::V1::Types::PrincipalDiagnosisNewOptional }, optional: true, nullable: false
          field :other_diagnosis_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::OtherDiagnosisInformationNewOptional] }, optional: true, nullable: false
          field :admitting_diagnosis, -> { Candid::HealthCareCodeInformation::V1::Types::AdmittingDiagnosisNewOptional }, optional: true, nullable: false
          field :patient_reasons_for_visit, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::PatientReasonForVisitNewOptional] }, optional: true, nullable: false
          field :external_causes_of_injury, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::ExternalCauseOfInjuryNewOptional] }, optional: true, nullable: false
          field :diagnosis_related_groups, -> { Candid::HealthCareCodeInformation::V1::Types::DiagnosisRelatedGroupNewOptional }, optional: true, nullable: false
          field :principal_procedure, -> { Candid::HealthCareCodeInformation::V1::Types::PrincipalProcedureInformationNewOptional }, optional: true, nullable: false
          field :other_procedure_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::OtherProcedureInformationNewOptional] }, optional: true, nullable: false
          field :occurrence_span_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::OccurrenceSpanInformationNewOptional] }, optional: true, nullable: false
          field :occurrence_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::OccurrenceInformationNewOptional] }, optional: true, nullable: false
          field :treatment_code_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::TreatmentCodeInformationNewOptional] }, optional: true, nullable: false
          field :value_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::ValueInformationNewOptional] }, optional: true, nullable: false
          field :condition_information, -> { Internal::Types::Array[Candid::HealthCareCodeInformation::V1::Types::ConditionInformationNewOptional] }, optional: true, nullable: false
        end
      end
    end
  end
end
