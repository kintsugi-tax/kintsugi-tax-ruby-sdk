# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ExemptionCreate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ExemptionCreate
  def public_exemption_type_enum(); end
  def public_exemption_type_enum=(str_); end
  def start_date(); end
  def start_date=(str_); end
  def customer_id(); end
  def customer_id=(str_); end
  def public_exemption_write_status_enum(); end
  def public_exemption_write_status_enum=(str_); end
  def certificate_type(); end
  def certificate_type=(str_); end
  def jurisdiction_use_percent(); end
  def jurisdiction_use_percent=(str_); end
  def end_date(); end
  def end_date=(str_); end
  def country_code(); end
  def country_code=(str_); end
  def jurisdiction(); end
  def jurisdiction=(str_); end
  def reseller(); end
  def reseller=(str_); end
  def fein(); end
  def fein=(str_); end
  def sales_tax_id(); end
  def sales_tax_id=(str_); end
  def transaction_id(); end
  def transaction_id=(str_); end
end
