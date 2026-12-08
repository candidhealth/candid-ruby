# frozen_string_literal: true

module Candid
  module EncountersUniversal
    module Types
      # Shared fields of UniversalEncounterCreateDeepOptional, excluding patient, tag_ids, and
      # submission_expectation. Consumers such as Charge Entry carry those fields elsewhere.
      class UniversalEncounterCreateDeepOptionalBase < Internal::Types::Model
        field :pay_to_address, -> { Candid::Commons::Types::StreetAddressLongZipOptional }, optional: true, nullable: false
        field :vitals, -> { Candid::Encounters::V4::Types::VitalsUpdate }, optional: true, nullable: false
        field :clinical_notes, -> { Internal::Types::Array[Candid::Encounters::V4::Types::ClinicalNoteCategoryCreateOptional] }, optional: true, nullable: false
        field :claim_supplemental_information, -> { Internal::Types::Array[Candid::Encounters::V4::Types::ClaimSupplementalInformationOptional] }, optional: true, nullable: false
        field :epsdt_referral, -> { Candid::Encounters::V4::Types::EpsdtReferralOptional }, optional: true, nullable: false
        field :existing_medications, -> { Internal::Types::Array[Candid::Encounters::V4::Types::MedicationOptional] }, optional: true, nullable: false
        field :guarantor, -> { Candid::Guarantor::V1::Types::GuarantorOptional }, optional: true, nullable: false
        field :subscriber_primary, -> { Candid::Individual::Types::SubscriberCreateOptional }, optional: true, nullable: false
        field :subscriber_secondary, -> { Candid::Individual::Types::SubscriberCreateOptional }, optional: true, nullable: false
        field :subscriber_tertiary, -> { Candid::Individual::Types::SubscriberCreateOptional }, optional: true, nullable: false
        field :interventions, -> { Internal::Types::Array[Candid::Encounters::V4::Types::InterventionOptional] }, optional: true, nullable: false
        field :schema_instances, -> { Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstanceOptional] }, optional: true, nullable: false
        field :external_claim_submission, -> { Candid::ClaimSubmission::V1::Types::ExternalClaimSubmissionCreateOptional }, optional: true, nullable: false
        field :service_lines, -> { Internal::Types::Array[Candid::ServiceLines::V2::Types::ServiceLineCreateOptional] }, optional: true, nullable: false
        field :patient_histories, -> { Internal::Types::Array[Candid::Encounters::V4::Types::PatientHistoryCategoryOptional] }, optional: true, nullable: false
        field :billing_notes, -> { Internal::Types::Array[Candid::BillingNotes::V2::Types::BillingNoteBaseOptional] }, optional: true, nullable: false
        field :service_facility, -> { Candid::ServiceFacility::Types::EncounterServiceFacilityUpdateWithOptionalAddress }, optional: true, nullable: false
        field :service_facility_id, -> { String }, optional: true, nullable: false
        field :rendering_provider, -> { Candid::EncounterProviders::V2::Types::RenderingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :referring_provider, -> { Candid::EncounterProviders::V2::Types::ReferringProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :initial_referring_provider, -> { Candid::EncounterProviders::V2::Types::InitialReferringProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :supervising_provider, -> { Candid::EncounterProviders::V2::Types::SupervisingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :treating_provider, -> { Candid::EncounterProviders::V2::Types::TreatingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :billing_provider, -> { Candid::EncounterProviders::V2::Types::BillingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :related_causes_information, -> { Candid::RelatedCauses::V1::Types::RelatedCausesInformationCreateOptional }, optional: true, nullable: false
        field :property_casualty_claim_number, -> { String }, optional: true, nullable: false
        field :accident_date, -> { String }, optional: true, nullable: false
        field :initial_treatment_date, -> { String }, optional: true, nullable: false
        field :property_casualty_patient_identifier, -> { Candid::PropertyAndCasualty::V1::Types::PropertyCasualtyPatientIdentifierCreateOptional }, optional: true, nullable: false
        field :health_care_code_information, -> { Candid::HealthCareCodeInformation::V1::Types::HealthCareCodeInformationCreateOptional }, optional: true, nullable: false
        field :attending_provider, -> { Candid::EncounterProviders::V2::Types::RenderingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :admission_hour, -> { Integer }, optional: true, nullable: false
        field :admission_type_code, -> { Candid::X12::V1::Types::TypeOfAdmissionOrVisitCode }, optional: true, nullable: false
        field :admission_source_code, -> { Candid::X12::V1::Types::PointOfOriginForAdmissionOrVisitCode }, optional: true, nullable: false
        field :discharge_hour, -> { Integer }, optional: true, nullable: false
        field :discharge_status, -> { Candid::X12::V1::Types::PatientDischargeStatusCode }, optional: true, nullable: false
        field :operating_provider, -> { Candid::EncounterProviders::V2::Types::RenderingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :other_operating_provider, -> { Candid::EncounterProviders::V2::Types::RenderingProviderUpdateWithOptionalAddress }, optional: true, nullable: false
        field :type_of_bill, -> { Candid::X12::V1::Types::TypeOfBillCompositeUpdateOptional }, optional: true, nullable: false
        field :accident_state_or_province_code, -> { Candid::Commons::Types::State }, optional: true, nullable: false
      end
    end
  end
end
