# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::TransactionItem
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::TransactionItem
  def id(); end
  def id=(str_); end
  def quantity(); end
  def quantity=(str_); end
  def amount(); end
  def amount=(str_); end
  def tax_amount_imported(); end
  def tax_amount_imported=(str_); end
  def tax_amount_calculated(); end
  def tax_amount_calculated=(str_); end
  def tax_liability_amount(); end
  def tax_liability_amount=(str_); end
  def exempt(); end
  def exempt=(str_); end
  def tax_items(); end
  def tax_items=(str_); end
  def product_id(); end
  def product_id=(str_); end
  def product_name(); end
  def product_name=(str_); end
  def description(); end
  def description=(str_); end
  def subtotal(); end
  def subtotal=(str_); end
  def discount(); end
  def discount=(str_); end
  def converted_amount(); end
  def converted_amount=(str_); end
  def converted_subtotal(); end
  def converted_subtotal=(str_); end
  def converted_discount(); end
  def converted_discount=(str_); end
  def converted_tax_amount_imported(); end
  def converted_tax_amount_imported=(str_); end
  def converted_tax_liability_amount(); end
  def converted_tax_liability_amount=(str_); end
end
