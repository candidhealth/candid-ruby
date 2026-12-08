# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      module Types
        # ChargeEntryPostBilledChange represents a change to a Charge Entry that occurred after a claim was created from
        # it. Action must be taken to resolve the update, and then the update should be marked as resolved.
        class ChargeEntryPostBilledChange < Internal::Types::Model
          field :id, -> { String }, optional: false, nullable: false
          field :message, -> { String }, optional: false, nullable: false
          field :resolved, -> { Internal::Types::Boolean }, optional: false, nullable: false
        end
      end
    end
  end
end
