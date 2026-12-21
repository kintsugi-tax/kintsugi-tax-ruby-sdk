# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ExemptionRequest
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ExemptionRequest
  def id(); end
  def id=(str_); end
  def organization_id(); end
  def organization_id=(str_); end
  def customer_id(); end
  def customer_id=(str_); end
  def customer_email(); end
  def customer_email=(str_); end
  def jurisdictions(); end
  def jurisdictions=(str_); end
  def public_exemption_request_status_enum(); end
  def public_exemption_request_status_enum=(str_); end
  def public_email_send_status_enum(); end
  def public_email_send_status_enum=(str_); end
  def expires_at(); end
  def expires_at=(str_); end
  def created_at(); end
  def created_at=(str_); end
  def customer_name(); end
  def customer_name=(str_); end
  def customer_company_name(); end
  def customer_company_name=(str_); end
  def notes_for_customer(); end
  def notes_for_customer=(str_); end
  def resent_at(); end
  def resent_at=(str_); end
end
