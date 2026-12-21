# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::TransactionCreate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::TransactionCreate
  def external_id(); end
  def external_id=(str_); end
  def date(); end
  def date=(str_); end
  def public_currency_enum(); end
  def public_currency_enum=(str_); end
  def public_transaction_type_enum(); end
  def public_transaction_type_enum=(str_); end
  def addresses(); end
  def addresses=(str_); end
  def items(); end
  def items=(str_); end
  def direction(); end
  def direction=(str_); end
  def original_transaction_id(); end
  def original_transaction_id=(str_); end
  def total_amount(); end
  def total_amount=(str_); end
  def customer(); end
  def customer=(str_); end
  def description(); end
  def description=(str_); end
  def marketplace(); end
  def marketplace=(str_); end
  def source(); end
  def source=(str_); end
end
