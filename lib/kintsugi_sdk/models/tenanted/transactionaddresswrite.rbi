# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::TransactionAddressWrite
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::TransactionAddressWrite
  def public_address_type_enum(); end
  def public_address_type_enum=(str_); end
  def street1(); end
  def street1=(str_); end
  def street2(); end
  def street2=(str_); end
  def city(); end
  def city=(str_); end
  def county(); end
  def county=(str_); end
  def state(); end
  def state=(str_); end
  def postal_code(); end
  def postal_code=(str_); end
  def country_code(); end
  def country_code=(str_); end
end
