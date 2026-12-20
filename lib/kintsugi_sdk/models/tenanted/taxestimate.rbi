# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::TaxEstimate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::TaxEstimate
  def organization_id(); end
  def organization_id=(str_); end
  def external_id(); end
  def external_id=(str_); end
  def date(); end
  def date=(str_); end
  def public_currency_enum(); end
  def public_currency_enum=(str_); end
  def has_active_registration(); end
  def has_active_registration=(str_); end
  def taxable_amount(); end
  def taxable_amount=(str_); end
  def total_tax_amount(); end
  def total_tax_amount=(str_); end
  def tax_rate(); end
  def tax_rate=(str_); end
  def addresses(); end
  def addresses=(str_); end
  def transaction_items(); end
  def transaction_items=(str_); end
end
