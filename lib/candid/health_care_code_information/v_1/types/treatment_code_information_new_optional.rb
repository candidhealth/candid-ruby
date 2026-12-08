# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class TreatmentCodeInformationNewOptional < Internal::Types::Model
          field :treatment_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::TreatmentCodeQualifier }, optional: true, nullable: false
          field :treatment_code, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
