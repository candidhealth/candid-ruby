# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class OccurrenceInformationNewOptional < Internal::Types::Model
          field :occurrence_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::OccurrenceInformationCodeQualifier }, optional: true, nullable: false
          field :occurrence_code, -> { String }, optional: true, nullable: false
          field :occurrence_date, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
