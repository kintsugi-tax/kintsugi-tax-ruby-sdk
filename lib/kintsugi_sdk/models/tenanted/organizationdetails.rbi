# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::OrganizationDetails
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::OrganizationDetails
  def primary_contact_name(); end
  def primary_contact_name=(str_); end
  def primary_contact_email(); end
  def primary_contact_email=(str_); end
  def registered_states(); end
  def registered_states=(str_); end
  def entity_type(); end
  def entity_type=(str_); end
  def ein_masked(); end
  def ein_masked=(str_); end
  def industry(); end
  def industry=(str_); end
  def client_since(); end
  def client_since=(str_); end
end
