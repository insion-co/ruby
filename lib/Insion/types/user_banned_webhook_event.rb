# frozen_string_literal: true

module Insion
  module Types
    class UserBannedWebhookEvent < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :event_id, -> { String }, optional: false, nullable: false, api_name: "eventId"

      field :event, -> { Insion::Types::UserBannedWebhookEventEvent }, optional: false, nullable: false

      field :timestamp, -> { String }, optional: false, nullable: false

      field :payload, -> { Insion::Types::WebhookUserPayload }, optional: false, nullable: false

      field :test, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
