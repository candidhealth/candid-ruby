# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      module Types
        # Fully optional universal encounter data supporting both professional and institutional claims.
        # patient.external_id and submission_expectation are omitted; use the top-level patient_external_id
        # and submission_expectation fields on the Charge Entry instead. Encounter metadata is carried in
        # schema_instances here, while the top-level metadata on the Charge Entry describes the Charge Entry itself.
        class ChargeEntryData < Internal::Types::Model
          field :patient, -> { Candid::ChargeEntry::V1::Types::ChargeEntryPatient }, optional: true, nullable: false
          field :tag_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false
        end
      end
    end
  end
end
