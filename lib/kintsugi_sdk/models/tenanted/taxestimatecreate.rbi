# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::TaxEstimateCreate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::TaxEstimateCreate
  def external_id(); end
  def external_id=(str_); end
  def date(); end
  def date=(str_); end
  def currency(); end
  def currency=(str_); end
  def addresses(); end
  def addresses=(str_); end
  def transaction_items(); end
  def transaction_items=(str_); end
  def direction(); end
  def direction=(str_); end
  def simulate_active_registration(); end
  def simulate_active_registration=(str_); end
  def customer(); end
  def customer=(str_); end
end
