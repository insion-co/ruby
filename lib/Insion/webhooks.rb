# frozen_string_literal: true

require "openssl"

module Insion
  module Webhooks
    # Check either signature header against the unmodified request body.
    def self.verify_signature(raw_body, signature:, secret:, previous_signature: nil)
      return false if secret.nil? || secret.empty?

      expected = OpenSSL::HMAC.hexdigest("SHA256", secret.encode(Encoding::UTF_8), raw_body)
      [signature, previous_signature].any? do |candidate|
        candidate.is_a?(String) &&
          candidate.b.match?(/\A[0-9a-f]{64}\z/n) &&
          OpenSSL.fixed_length_secure_compare(expected, candidate)
      end
    end
  end
end
