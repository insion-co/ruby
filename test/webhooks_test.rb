# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/Insion/webhooks"

class WebhooksTest < Minitest::Test
  def test_verifies_exact_body_and_either_signature_header
    body = "{ \"text\": \"café\" }\n".b
    secret = "insion-test-secret"
    signature = "69d1ca5242b23b5d44dde24760b429d2dfcec3d0801f7876eb28f4adbebe4727"
    verifier = Insion::Webhooks

    assert verifier.verify_signature(body, signature: signature, secret: secret)
    assert verifier.verify_signature(body, signature: nil, secret: secret, previous_signature: signature)
    assert verifier.verify_signature(body, signature: "malformed", secret: secret, previous_signature: signature)
    refute verifier.verify_signature(body.byteslice(0...-1), signature: signature, secret: secret)
    refute verifier.verify_signature(body, signature: signature, secret: "wrong-secret")
    refute verifier.verify_signature(body, signature: signature, secret: "")
    refute verifier.verify_signature(body, signature: nil, secret: secret)
    refute verifier.verify_signature(body, signature: "z" * 64, secret: secret)
  end
end
