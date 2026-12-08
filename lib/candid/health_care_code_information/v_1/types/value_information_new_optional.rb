# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class ValueInformationNewOptional < Internal::Types::Model
          field :value_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::ValueCodeQualifier }, optional: true, nullable: false
          field :value_code, -> { String }, optional: true, nullable: false
          field :value_code_amount, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
