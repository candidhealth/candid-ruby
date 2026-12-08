# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      module Types
        class ChargeEntry < Internal::Types::Model
          field :id, -> { String }, optional: false, nullable: false
          field :status, -> { Candid::ChargeEntry::V1::Types::ChargeEntryStatus }, optional: false, nullable: false
          field :data, -> { Candid::ChargeEntry::V1::Types::ChargeEntryData }, optional: false, nullable: false
          field :submission_expectation, -> { Candid::Encounters::V4::Types::EncounterSubmissionExpectation }, optional: false, nullable: false
          field :date_of_service, -> { String }, optional: true, nullable: false
          field :patient_external_id, -> { String }, optional: false, nullable: false
          field :charge_external_id, -> { String }, optional: false, nullable: false
          field :ehr_source_url, -> { String }, optional: true, nullable: false
          field :originating_system, -> { String }, optional: true, nullable: false
          field :claim_creation_category, -> { String }, optional: true, nullable: false
          field :metadata, -> { Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance] }, optional: true, nullable: false
          field :updates, -> { Internal::Types::Array[Candid::ChargeEntry::V1::Types::ChargeEntryPostBilledChange] }, optional: false, nullable: false
        end
      end
    end
  end
end
