# frozen_string_literal: true

module Candid
  module ChargeEntry
    module V1
      class Client
        # @param client [Candid::Internal::Http::RawClient]
        # @param base_url [String, nil]
        # @param environment [Hash[Symbol, String], nil]
        #
        # @return [void]
        def initialize(client:, base_url: nil, environment: nil)
          @client = client
          @base_url = base_url
          @environment = environment
        end

        # @param request_options [Hash]
        # @param params [Candid::ChargeEntry::V1::Types::CreateChargeEntryRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntry]
        def create(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "POST",
            path: "/api/charge_entries/v1",
            body: Candid::ChargeEntry::V1::Types::CreateChargeEntryRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntry.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Create a Charge Entry from a pre-encounter patient and appointment. This endpoint is intended to be used by
        # consumers who are managing
        # patients and appointments in the pre-encounter service. Consumers who are not taking advantage
        # of the pre-encounter service should use the standard create endpoint.
        #
        # At encounter creation time, information from the provided patient and appointment objects will be populated
        # where applicable. In particular, the following fields are populated from the patient and appointment objects:
        #   - Patient
        #   - Referring Provider
        #   - Subscriber Primary
        #   - Subscriber Secondary
        #   - Referral Number
        #   - Responsible Party
        #   - Guarantor
        #
        # Note that these fields should not be populated in the ChargeEntryData property of this endpoint, as they will
        # be overwritten at encounter creation time.
        #
        # Utilizing this endpoint opts you into automatic updating of the encounter when the patient or appointment is
        # updated, assuming the
        # encounter has not already been submitted or adjudicated.
        #
        # @param request_options [Hash]
        # @param params [Candid::ChargeEntry::V1::Types::CreateChargeEntryFromPreEncounterRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntry]
        def create_from_pre_encounter_patient(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "POST",
            path: "/api/charge_entries/v1/create-from-pre-encounter",
            body: Candid::ChargeEntry::V1::Types::CreateChargeEntryFromPreEncounterRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntry.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Update a Charge Entry. The status of a Charge Entry cannot be changed through this endpoint; use set_status
        # instead.
        #
        # @param request_options [Hash]
        # @param params [Candid::ChargeEntry::V1::Types::ChargeEntryUpdate]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [Candid::ChargeEntry::V1::Types::ChargeEntryId] :charge_entry_id
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntry]
        def update(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          request_data = Candid::ChargeEntry::V1::Types::ChargeEntryUpdate.new(params).to_h
          non_body_param_names = ["charge_entry_id"]
          body = request_data.except(*non_body_param_names)

          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "PATCH",
            path: "/api/charge_entries/v1/#{params[:charge_entry_id]}",
            body: body,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntry.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Set the status of a Charge Entry. Only Charge Entries in the billable status are eligible to become claims.
        #
        # @param request_options [Hash]
        # @param params [Candid::ChargeEntry::V1::Types::SetChargeEntryStatusRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [Candid::ChargeEntry::V1::Types::ChargeEntryId] :charge_entry_id
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntry]
        def set_status(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          request_data = Candid::ChargeEntry::V1::Types::SetChargeEntryStatusRequest.new(params).to_h
          non_body_param_names = ["charge_entry_id"]
          body = request_data.except(*non_body_param_names)

          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "POST",
            path: "/api/charge_entries/v1/#{params[:charge_entry_id]}/status",
            body: body,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntry.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [Candid::ChargeEntry::V1::Types::ChargeEntryId] :charge_entry_id
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntry]
        def get(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "GET",
            path: "/api/charge_entries/v1/#{params[:charge_entry_id]}",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntry.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [Integer, nil] :limit
        # @option params [String, nil] :page_token
        # @option params [Candid::ChargeEntry::V1::Types::ChargeEntrySortField, nil] :sort
        # @option params [Candid::Commons::Types::SortDirection, nil] :sort_direction
        # @option params [String, nil] :patient_external_id
        # @option params [String, nil] :charge_external_id
        # @option params [Candid::ChargeEntry::V1::Types::ChargeEntryStatus, nil] :status
        # @option params [String, nil] :date_of_service_min
        # @option params [String, nil] :date_of_service_max
        # @option params [Boolean, nil] :exclude_charges_linked_to_claims
        # @option params [String, nil] :claim_ids
        # @option params [String, nil] :claim_creation_ids
        # @option params [String, nil] :billing_provider_npis
        # @option params [String, nil] :service_facility_name
        # @option params [String, nil] :primary_payer_ids
        # @option params [String, nil] :primary_payer_names
        # @option params [String, nil] :rendering_provider_npis
        # @option params [String, nil] :rendering_provider_names
        # @option params [String, nil] :supervising_provider_npis
        # @option params [String, nil] :supervising_provider_names
        # @option params [Candid::Claims::Types::ClaimStatus, nil] :claim_status
        # @option params [String, nil] :claim_creation_category
        # @option params [String, nil] :tags
        # @option params [String, nil] :patient_names
        # @option params [String, nil] :patient_external_id_ranked_sort
        # @option params [Candid::ChargeEntry::V1::Types::ChargeEntryStatus, nil] :status_ranked_sort
        # @option params [String, nil] :charge_external_id_ranked_sort
        # @option params [String, nil] :date_of_service_min_ranked_sort
        # @option params [String, nil] :date_of_service_max_ranked_sort
        # @option params [String, nil] :claim_ids_ranked_sort
        # @option params [String, nil] :claim_creation_ids_ranked_sort
        # @option params [String, nil] :billing_provider_npis_ranked_sort
        # @option params [String, nil] :service_facility_name_ranked_sort
        # @option params [String, nil] :primary_payer_ids_ranked_sort
        # @option params [String, nil] :primary_payer_names_ranked_sort
        # @option params [String, nil] :rendering_provider_npis_ranked_sort
        # @option params [String, nil] :rendering_provider_names_ranked_sort
        # @option params [String, nil] :supervising_provider_npis_ranked_sort
        # @option params [String, nil] :supervising_provider_names_ranked_sort
        # @option params [String, nil] :claim_creation_category_ranked_sort
        # @option params [String, nil] :tags_ranked_sort
        # @option params [String, nil] :patient_names_ranked_sort
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntryPage]
        def get_all(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          query_param_names = %i[limit page_token sort sort_direction patient_external_id charge_external_id status date_of_service_min date_of_service_max exclude_charges_linked_to_claims claim_ids claim_creation_ids billing_provider_npis service_facility_name primary_payer_ids primary_payer_names rendering_provider_npis rendering_provider_names supervising_provider_npis supervising_provider_names claim_status claim_creation_category tags patient_names patient_external_id_ranked_sort status_ranked_sort charge_external_id_ranked_sort date_of_service_min_ranked_sort date_of_service_max_ranked_sort claim_ids_ranked_sort claim_creation_ids_ranked_sort billing_provider_npis_ranked_sort service_facility_name_ranked_sort primary_payer_ids_ranked_sort primary_payer_names_ranked_sort rendering_provider_npis_ranked_sort rendering_provider_names_ranked_sort supervising_provider_npis_ranked_sort supervising_provider_names_ranked_sort claim_creation_category_ranked_sort tags_ranked_sort patient_names_ranked_sort]
          query_params = {}
          query_params["limit"] = params[:limit] if params.key?(:limit)
          query_params["page_token"] = params[:page_token] if params.key?(:page_token)
          query_params["sort"] = params[:sort] if params.key?(:sort)
          query_params["sort_direction"] = params[:sort_direction] if params.key?(:sort_direction)
          query_params["patient_external_id"] = params[:patient_external_id] if params.key?(:patient_external_id)
          query_params["charge_external_id"] = params[:charge_external_id] if params.key?(:charge_external_id)
          query_params["status"] = params[:status] if params.key?(:status)
          query_params["date_of_service_min"] = params[:date_of_service_min] if params.key?(:date_of_service_min)
          query_params["date_of_service_max"] = params[:date_of_service_max] if params.key?(:date_of_service_max)
          query_params["exclude_charges_linked_to_claims"] = params[:exclude_charges_linked_to_claims] if params.key?(:exclude_charges_linked_to_claims)
          query_params["claim_ids"] = params[:claim_ids] if params.key?(:claim_ids)
          query_params["claim_creation_ids"] = params[:claim_creation_ids] if params.key?(:claim_creation_ids)
          query_params["billing_provider_npis"] = params[:billing_provider_npis] if params.key?(:billing_provider_npis)
          query_params["service_facility_name"] = params[:service_facility_name] if params.key?(:service_facility_name)
          query_params["primary_payer_ids"] = params[:primary_payer_ids] if params.key?(:primary_payer_ids)
          query_params["primary_payer_names"] = params[:primary_payer_names] if params.key?(:primary_payer_names)
          query_params["rendering_provider_npis"] = params[:rendering_provider_npis] if params.key?(:rendering_provider_npis)
          query_params["rendering_provider_names"] = params[:rendering_provider_names] if params.key?(:rendering_provider_names)
          query_params["supervising_provider_npis"] = params[:supervising_provider_npis] if params.key?(:supervising_provider_npis)
          query_params["supervising_provider_names"] = params[:supervising_provider_names] if params.key?(:supervising_provider_names)
          query_params["claim_status"] = params[:claim_status] if params.key?(:claim_status)
          query_params["claim_creation_category"] = params[:claim_creation_category] if params.key?(:claim_creation_category)
          query_params["tags"] = params[:tags] if params.key?(:tags)
          query_params["patient_names"] = params[:patient_names] if params.key?(:patient_names)
          query_params["patient_external_id_ranked_sort"] = params[:patient_external_id_ranked_sort] if params.key?(:patient_external_id_ranked_sort)
          query_params["status_ranked_sort"] = params[:status_ranked_sort] if params.key?(:status_ranked_sort)
          query_params["charge_external_id_ranked_sort"] = params[:charge_external_id_ranked_sort] if params.key?(:charge_external_id_ranked_sort)
          query_params["date_of_service_min_ranked_sort"] = params[:date_of_service_min_ranked_sort] if params.key?(:date_of_service_min_ranked_sort)
          query_params["date_of_service_max_ranked_sort"] = params[:date_of_service_max_ranked_sort] if params.key?(:date_of_service_max_ranked_sort)
          query_params["claim_ids_ranked_sort"] = params[:claim_ids_ranked_sort] if params.key?(:claim_ids_ranked_sort)
          query_params["claim_creation_ids_ranked_sort"] = params[:claim_creation_ids_ranked_sort] if params.key?(:claim_creation_ids_ranked_sort)
          query_params["billing_provider_npis_ranked_sort"] = params[:billing_provider_npis_ranked_sort] if params.key?(:billing_provider_npis_ranked_sort)
          query_params["service_facility_name_ranked_sort"] = params[:service_facility_name_ranked_sort] if params.key?(:service_facility_name_ranked_sort)
          query_params["primary_payer_ids_ranked_sort"] = params[:primary_payer_ids_ranked_sort] if params.key?(:primary_payer_ids_ranked_sort)
          query_params["primary_payer_names_ranked_sort"] = params[:primary_payer_names_ranked_sort] if params.key?(:primary_payer_names_ranked_sort)
          query_params["rendering_provider_npis_ranked_sort"] = params[:rendering_provider_npis_ranked_sort] if params.key?(:rendering_provider_npis_ranked_sort)
          query_params["rendering_provider_names_ranked_sort"] = params[:rendering_provider_names_ranked_sort] if params.key?(:rendering_provider_names_ranked_sort)
          query_params["supervising_provider_npis_ranked_sort"] = params[:supervising_provider_npis_ranked_sort] if params.key?(:supervising_provider_npis_ranked_sort)
          query_params["supervising_provider_names_ranked_sort"] = params[:supervising_provider_names_ranked_sort] if params.key?(:supervising_provider_names_ranked_sort)
          query_params["claim_creation_category_ranked_sort"] = params[:claim_creation_category_ranked_sort] if params.key?(:claim_creation_category_ranked_sort)
          query_params["tags_ranked_sort"] = params[:tags_ranked_sort] if params.key?(:tags_ranked_sort)
          query_params["patient_names_ranked_sort"] = params[:patient_names_ranked_sort] if params.key?(:patient_names_ranked_sort)
          params.except(*query_param_names)

          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "GET",
            path: "/api/charge_entries/v1",
            query: query_params,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntryPage.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # @param request_options [Hash]
        # @param params [Candid::ChargeEntry::V1::Types::FindChargeEntriesByMetadataRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @return [Candid::ChargeEntry::V1::Types::ChargeEntryPage]
        def find_by_metadata(request_options: {}, **params)
          params = Candid::Internal::Types::Utils.normalize_keys(params)
          request = Candid::Internal::JSON::Request.new(
            base_url: request_options[:base_url] || @base_url || @environment&.dig(:candid_api),
            method: "POST",
            path: "/api/charge_entries/v1/find-by-metadata",
            body: Candid::ChargeEntry::V1::Types::FindChargeEntriesByMetadataRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Candid::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Candid::ChargeEntry::V1::Types::ChargeEntryPage.load(response.body)
          else
            error_class = Candid::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end
    end
  end
end
