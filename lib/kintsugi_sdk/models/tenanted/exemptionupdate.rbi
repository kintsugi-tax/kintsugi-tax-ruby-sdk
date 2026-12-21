# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ExemptionUpdate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ExemptionUpdate
  def start_date(); end
  def start_date=(str_); end
  def reseller(); end
  def reseller=(str_); end
  def public_exemption_write_status_enum(); end
  def public_exemption_write_status_enum=(str_); end
  def end_date(); end
  def end_date=(str_); end
  def fein(); end
  def fein=(str_); end
  def sales_tax_id(); end
  def sales_tax_id=(str_); end
  def request_id(); end
  def request_id=(str_); end
end
