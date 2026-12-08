# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          # The subscriber's address. Required when ssn is not provided.
          class MbiLookupAddress < Internal::Types::Model
            field :address_1, -> { String }, optional: true, nullable: false
            field :address_2, -> { String }, optional: true, nullable: false
            field :city, -> { String }, optional: true, nullable: false
            field :state, -> { String }, optional: true, nullable: false
            field :postal_code, -> { String }, optional: true, nullable: false
            field :country_code, -> { String }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
