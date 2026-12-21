# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ApiKey
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ApiKey
  def id(); end
  def id=(str_); end
  def public_api_key_kind_enum(); end
  def public_api_key_kind_enum=(str_); end
  def scope(); end
  def scope=(str_); end
  def organization_id(); end
  def organization_id=(str_); end
  def client_organization_id(); end
  def client_organization_id=(str_); end
  def client_organization_name(); end
  def client_organization_name=(str_); end
  def created_at(); end
  def created_at=(str_); end
  def expires_at(); end
  def expires_at=(str_); end
end
