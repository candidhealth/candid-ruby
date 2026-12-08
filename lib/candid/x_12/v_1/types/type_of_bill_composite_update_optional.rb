# frozen_string_literal: true

module Candid
  module X12
    module V1
      module Types
        # Fully optional variant of TypeOfBillCompositeUpdate for deep-optional contexts such as
        # claim preview. Set either raw_code or the three composite fields (type_of_facility,
        # type_of_care, frequency_code). If both are provided, raw_code takes precedence.
        class TypeOfBillCompositeUpdateOptional < Internal::Types::Model
          field :raw_code, -> { String }, optional: true, nullable: false
          field :type_of_facility, -> { Candid::X12::V1::Types::TypeOfFacilityCode }, optional: true, nullable: false
          field :type_of_care, -> { Candid::X12::V1::Types::TypeOfCareCode }, optional: true, nullable: false
          field :frequency_code, -> { Candid::X12::V1::Types::TypeOfBillFrequencyCode }, optional: true, nullable: false
        end
      end
    end
  end
end
