# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          # An object representing the data for an MBI lookup request. You must provide either
          # subscriber.ssn or subscriber.address.state.
          class MbiLookupRequest < Internal::Types::Model
            field :provider, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MbiLookupProvider }, optional: false, nullable: false
            field :subscriber, -> { Candid::PreEncounter::EligibilityChecks::V1::Types::MbiLookupSubscriber }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
