# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class PrincipalProcedureInformationNewOptional < Internal::Types::Model
          field :principal_procedure_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::PrincipalProcedureInformationCodeQualifier }, optional: true, nullable: false
          field :principal_procedure_code, -> { String }, optional: true, nullable: false
          field :procedure_date, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
