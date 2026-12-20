# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::Period
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::Period
  def start_date(); end
  def start_date=(str_); end
  def end_date(); end
  def end_date=(str_); end
  def transaction_count(); end
  def transaction_count=(str_); end
  def included_count(); end
  def included_count=(str_); end
  def exempted_count(); end
  def exempted_count=(str_); end
  def marketplace_count(); end
  def marketplace_count=(str_); end
  def transactions_amount(); end
  def transactions_amount=(str_); end
  def tax_liability_amount(); end
  def tax_liability_amount=(str_); end
  def imported_tax_liability_amount(); end
  def imported_tax_liability_amount=(str_); end
  def status(); end
  def status=(str_); end
  def sales_or_transactions(); end
  def sales_or_transactions=(str_); end
  def period_model(); end
  def period_model=(str_); end
  def sales_threshold(); end
  def sales_threshold=(str_); end
  def transactions_threshold(); end
  def transactions_threshold=(str_); end
  def include_marketplace_transactions(); end
  def include_marketplace_transactions=(str_); end
  def refunds_offset_sales_threshold(); end
  def refunds_offset_sales_threshold=(str_); end
  def refunds_offset_transaction_threshold(); end
  def refunds_offset_transaction_threshold=(str_); end
  def treatment_of_exempt_transactions(); end
  def treatment_of_exempt_transactions=(str_); end
end
