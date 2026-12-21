# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::OrganizationFilingMetrics
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::OrganizationFilingMetrics
  def total_filings(); end
  def total_filings=(str_); end
  def filed(); end
  def filed=(str_); end
  def pending_approval(); end
  def pending_approval=(str_); end
  def overdue(); end
  def overdue=(str_); end
  def liability_by_currency(); end
  def liability_by_currency=(str_); end
end
