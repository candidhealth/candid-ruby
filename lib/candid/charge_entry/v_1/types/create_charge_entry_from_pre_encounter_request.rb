# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      module Types
        class CreateChargeEntryFromPreEncounterRequest < Internal::Types::Model
          field :data, -> { Candid::ChargeEntry::V1::Types::ChargeEntryData }, optional: false, nullable: false
          field :charge_external_id, -> { String }, optional: false, nullable: false
          field :pre_encounter_patient_id, -> { String }, optional: false, nullable: false
          field :pre_encounter_appointment_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false
          field :submission_expectation, -> { Candid::Encounters::V4::Types::EncounterSubmissionExpectation }, optional: true, nullable: false
          field :status, -> { Candid::ChargeEntry::V1::Types::ChargeEntryStatus }, optional: false, nullable: false
          field :originating_system, -> { String }, optional: true, nullable: false
          field :claim_creation_category, -> { String }, optional: true, nullable: false
          field :ehr_source_url, -> { String }, optional: true, nullable: false
          field :attachment_external_document_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false
          field :metadata, -> { Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance] }, optional: true, nullable: false
          field :hl_7_message_type, -> { Candid::ChargeEntry::V1::Types::Hl7MessageType }, optional: true, nullable: false, api_name: "hl7_message_type"
        end
      end
    end
  end
end
