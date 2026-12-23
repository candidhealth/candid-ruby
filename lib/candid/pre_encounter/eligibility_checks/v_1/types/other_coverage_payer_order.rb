# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          module OtherCoveragePayerOrder
            extend Candid::Internal::Types::Enum

            PRIMARY = "PRIMARY"
            SECONDARY = "SECONDARY"
            TERTIARY = "TERTIARY"
            UNSPECIFIED = "UNSPECIFIED"
          end
        end
      end
    end
  end
end
