# frozen_string_literal: true

module Insion
  module Types
    class WebhookUserPayload < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

      field :client_url, -> { String }, optional: true, nullable: false, api_name: "clientUrl"

      field :protected, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :metadata, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :status, -> { Insion::Types::WebhookUserPayloadStatus }, optional: false, nullable: false

      field :status_updated_at, -> { String }, optional: false, nullable: false, api_name: "statusUpdatedAt"

      field :status_updated_via, -> { String }, optional: false, nullable: false, api_name: "statusUpdatedVia"
    end
  end
end
