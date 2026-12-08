# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      module Types
        class SetChargeEntryStatusRequest < Internal::Types::Model
          field :charge_entry_id, -> { String }, optional: false, nullable: false
          field :status, -> { Candid::ChargeEntry::V1::Types::ChargeEntryStatus }, optional: false, nullable: false
        end
      end
    end
  end
end
