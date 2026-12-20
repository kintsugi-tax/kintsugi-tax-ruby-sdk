# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::FilingSalesBreakdown
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::FilingSalesBreakdown
  def total_taxable_sales(); end
  def total_taxable_sales=(str_); end
  def exempt_sales(); end
  def exempt_sales=(str_); end
  def marketplace_transaction_count(); end
  def marketplace_transaction_count=(str_); end
  def credits_utilized(); end
  def credits_utilized=(str_); end
  def deferred_transaction_count(); end
  def deferred_transaction_count=(str_); end
end
