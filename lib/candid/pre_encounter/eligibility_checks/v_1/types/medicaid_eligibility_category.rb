# frozen_string_literal: true

module Candid
  module PreEncounter
    module EligibilityChecks
      module V1
        module Types
          module MedicaidEligibilityCategory
            extend Candid::Internal::Types::Enum

            SSI = "SSI"
            AGED_BLIND_DISABLED = "AGED_BLIND_DISABLED"
            SED_WAIVER = "SED_WAIVER"
            DISABILITY_WAIVER = "DISABILITY_WAIVER"
            LONG_TERM_CARE = "LONG_TERM_CARE"
            FOSTER_CARE = "FOSTER_CARE"
            TANF = "TANF"
            CHIP = "CHIP"
            QMB = "QMB"
            SLMB = "SLMB"
            QI = "QI"
            QDWI = "QDWI"
            MEDICALLY_NEEDY = "MEDICALLY_NEEDY"
            STAR_PLUS = "STAR_PLUS"
            TITLE_XIX = "TITLE_XIX"
            STAR = "STAR"
            OTHER = "OTHER"
          end
        end
      end
    end
  end
end
