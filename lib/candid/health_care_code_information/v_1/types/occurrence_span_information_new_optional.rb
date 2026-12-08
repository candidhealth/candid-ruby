# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class OccurrenceSpanInformationNewOptional < Internal::Types::Model
          field :occurrence_span_code_qualifier, -> { Candid::HealthCareCodeInformation::V1::Types::OccurrenceSpanCodeQualifier }, optional: true, nullable: false
          field :occurrence_span_code, -> { String }, optional: true, nullable: false
          field :occurrence_span_date, -> { Candid::HealthCareCodeInformation::V1::Types::Rd8DateOptional }, optional: true, nullable: false
        end
      end
    end
  end
end
