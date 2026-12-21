# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::Transaction
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::Transaction
  def id(); end
  def id=(str_); end
  def organization_id(); end
  def organization_id=(str_); end
  def external_id(); end
  def external_id=(str_); end
  def date(); end
  def date=(str_); end
  def public_transaction_type_enum(); end
  def public_transaction_type_enum=(str_); end
  def public_transaction_status_enum(); end
  def public_transaction_status_enum=(str_); end
  def public_transaction_direction_enum(); end
  def public_transaction_direction_enum=(str_); end
  def source(); end
  def source=(str_); end
  def public_currency_enum(); end
  def public_currency_enum=(str_); end
  def total_amount(); end
  def total_amount=(str_); end
  def taxable_amount(); end
  def taxable_amount=(str_); end
  def total_tax_amount_imported(); end
  def total_tax_amount_imported=(str_); end
  def total_tax_amount_calculated(); end
  def total_tax_amount_calculated=(str_); end
  def total_tax_liability_amount(); end
  def total_tax_liability_amount=(str_); end
  def final_total_amount(); end
  def final_total_amount=(str_); end
  def has_exemptions(); end
  def has_exemptions=(str_); end
  def locked(); end
  def locked=(str_); end
  def processing_status(); end
  def processing_status=(str_); end
  def public_tax_liability_source_enum(); end
  def public_tax_liability_source_enum=(str_); end
  def public_address_status_enum(); end
  def public_address_status_enum=(str_); end
  def created_at(); end
  def created_at=(str_); end
  def addresses(); end
  def addresses=(str_); end
  def items(); end
  def items=(str_); end
  def external_friendly_id(); end
  def external_friendly_id=(str_); end
  def customer_id(); end
  def customer_id=(str_); end
  def customer_name(); end
  def customer_name=(str_); end
  def customer_external_id(); end
  def customer_external_id=(str_); end
  def connection_id(); end
  def connection_id=(str_); end
  def description(); end
  def description=(str_); end
  def total_discount(); end
  def total_discount=(str_); end
  def marketplace(); end
  def marketplace=(str_); end
  def shop_date(); end
  def shop_date=(str_); end
  def destination_currency(); end
  def destination_currency=(str_); end
  def conversion_rate(); end
  def conversion_rate=(str_); end
  def converted_total_amount(); end
  def converted_total_amount=(str_); end
  def converted_total_tax_liability_amount(); end
  def converted_total_tax_liability_amount=(str_); end
  def converted_total_discount(); end
  def converted_total_discount=(str_); end
  def converted_final_total_amount(); end
  def converted_final_total_amount=(str_); end
  def updated_at(); end
  def updated_at=(str_); end
end
