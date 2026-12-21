# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ApiKeyCreate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ApiKeyCreate
  def public_api_key_kind_enum(); end
  def public_api_key_kind_enum=(str_); end
  def expires_at(); end
  def expires_at=(str_); end
end
