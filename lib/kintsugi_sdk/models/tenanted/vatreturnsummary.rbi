# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::VatReturnSummary
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::VatReturnSummary
  def total_output_vat(); end
  def total_output_vat=(str_); end
  def total_input_vat(); end
  def total_input_vat=(str_); end
  def net_vat_payable(); end
  def net_vat_payable=(str_); end
  def total_sales_ex_vat(); end
  def total_sales_ex_vat=(str_); end
  def total_purchases_ex_vat(); end
  def total_purchases_ex_vat=(str_); end
end
