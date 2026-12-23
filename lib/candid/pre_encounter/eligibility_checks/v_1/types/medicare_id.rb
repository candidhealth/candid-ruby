# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          class MedicareId < Internal::Types::Model
            field :value, -> { String }, optional: false, nullable: false
            field :source, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MedicareIdSource }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
