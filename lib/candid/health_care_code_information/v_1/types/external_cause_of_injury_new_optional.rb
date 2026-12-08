# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class ExternalCauseOfInjuryNewOptional < Internal::Types::Model
          field :external_cause_of_injury_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::ExternalCauseOfInjuryCodeQualifier }, optional: true, nullable: false
          field :external_cause_of_injury_code, -> { String }, optional: true, nullable: false
          field :present_on_admission_indicator, -> { Candid::HealthCareCodeInformation::V1::Types::PresentOnAdmissionIndicatorCode }, optional: true, nullable: false
        end
      end
    end
  end
end
