# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::RelatedTransaction
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::RelatedTransaction
  def id(); end
  def id=(str_); end
  def external_id(); end
  def external_id=(str_); end
  def date(); end
  def date=(str_); end
  def public_transaction_status_enum(); end
  def public_transaction_status_enum=(str_); end
  def total_amount(); end
  def total_amount=(str_); end
  def total_tax_amount_calculated(); end
  def total_tax_amount_calculated=(str_); end
  def public_currency_enum(); end
  def public_currency_enum=(str_); end
  def external_friendly_id(); end
  def external_friendly_id=(str_); end
  def customer_name(); end
  def customer_name=(str_); end
  def description(); end
  def description=(str_); end
  def shop_date(); end
  def shop_date=(str_); end
  def state(); end
  def state=(str_); end
  def country_code(); end
  def country_code=(str_); end
  def destination_currency(); end
  def destination_currency=(str_); end
  def converted_total_amount(); end
  def converted_total_amount=(str_); end
  def converted_total_tax_amount_calculated(); end
  def converted_total_tax_amount_calculated=(str_); end
end
