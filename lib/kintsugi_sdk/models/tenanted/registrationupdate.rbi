# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::RegistrationUpdate
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::RegistrationUpdate
  def public_filing_frequency_enum(); end
  def public_filing_frequency_enum=(str_); end
  def auto_registered(); end
  def auto_registered=(str_); end
  def do_not_file(); end
  def do_not_file=(str_); end
  def is_pre_collecting(); end
  def is_pre_collecting=(str_); end
  def public_registrations_regime_enum(); end
  def public_registrations_regime_enum=(str_); end
  def public_change_regime_status_enum(); end
  def public_change_regime_status_enum=(str_); end
  def registration_date(); end
  def registration_date=(str_); end
  def registration_email(); end
  def registration_email=(str_); end
  def create_filings_from(); end
  def create_filings_from=(str_); end
  def registration_requested(); end
  def registration_requested=(str_); end
  def registration_completed(); end
  def registration_completed=(str_); end
  def deregistration_requested(); end
  def deregistration_requested=(str_); end
  def deregistration_completed(); end
  def deregistration_completed=(str_); end
  def comment(); end
  def comment=(str_); end
  def ior_number(); end
  def ior_number=(str_); end
end
