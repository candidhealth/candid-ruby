# frozen_string_literal: true

module Candid
  module HealthCareCodeInformation
    module V1
      module Types
        class Rd8DateOptional < Internal::Types::Model
          field :start, -> { String }, optional: true, nullable: false
          field :end_, -> { String }, optional: true, nullable: false, api_name: "end"
        end
      end
    end
  end
end
