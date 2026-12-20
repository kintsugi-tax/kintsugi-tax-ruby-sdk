# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::V1::CreditNoteCreate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::V1::CreditNoteCreate
  def external_id(); end
  def external_id=(str_); end
  def date(); end
  def date=(str_); end
  def status(); end
  def status=(str_); end
  def total_amount(); end
  def total_amount=(str_); end
  def currency_enum(); end
  def currency_enum=(str_); end
  def transaction_items(); end
  def transaction_items=(str_); end
  def external_friendly_id(); end
  def external_friendly_id=(str_); end
  def secondary_external_id(); end
  def secondary_external_id=(str_); end
  def description(); end
  def description=(str_); end
  def marketplace(); end
  def marketplace=(str_); end
  def tax_amount_imported(); end
  def tax_amount_imported=(str_); end
  def tax_rate_imported(); end
  def tax_rate_imported=(str_); end
  def taxable_amount(); end
  def taxable_amount=(str_); end
  def addresses(); end
  def addresses=(str_); end
  def is_tax_inclusive(); end
  def is_tax_inclusive=(str_); end
end
