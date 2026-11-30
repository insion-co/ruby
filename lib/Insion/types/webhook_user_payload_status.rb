# frozen_string_literal: true

module Insion
  module Types
    module WebhookUserPayloadStatus
      extend Insion::Internal::Types::Enum

      SUSPENDED = "Suspended"
      COMPLIANT = "Compliant"
      BANNED = "Banned"
    end
  end
end
