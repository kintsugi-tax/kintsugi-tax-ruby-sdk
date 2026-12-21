# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ErrorEnvelope
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ErrorEnvelope
  def error_code(); end
  def error_code=(str_); end
  def message(); end
  def message=(str_); end
  def request_id(); end
  def request_id=(str_); end
  def errors(); end
  def errors=(str_); end
end
