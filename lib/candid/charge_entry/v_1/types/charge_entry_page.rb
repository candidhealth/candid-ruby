# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      module Types
        class ChargeEntryPage < Internal::Types::Model
          field :items, -> { Internal::Types::Array[Candid::ChargeEntry::V1::Types::ChargeEntry] }, optional: false, nullable: false
          field :item_count, -> { Integer }, optional: false, nullable: false
        end
      end
    end
  end
end
