# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ConnectionSettings
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ConnectionSettings
  def id(); end
  def id=(str_); end
  def tax_collection_enabled(); end
  def tax_collection_enabled=(str_); end
  def default_country_code(); end
  def default_country_code=(str_); end
  def netsuite_sync_mode(); end
  def netsuite_sync_mode=(str_); end
  def airwallex_historical_sync_start_date(); end
  def airwallex_historical_sync_start_date=(str_); end
  def woocommerce_historical_sync_start_date(); end
  def woocommerce_historical_sync_start_date=(str_); end
  def netsuite_historical_sync_start_date(); end
  def netsuite_historical_sync_start_date=(str_); end
  def microsoft_d365_historical_sync_start_date(); end
  def microsoft_d365_historical_sync_start_date=(str_); end
  def amazon_historical_sync_start_date(); end
  def amazon_historical_sync_start_date=(str_); end
  def netsuite_account_id(); end
  def netsuite_account_id=(str_); end
  def netsuite_subsidiary_id(); end
  def netsuite_subsidiary_id=(str_); end
  def is_oneworld_account(); end
  def is_oneworld_account=(str_); end
  def dualentry_company_id(); end
  def dualentry_company_id=(str_); end
  def apideck_connection_state(); end
  def apideck_connection_state=(str_); end
  def needs_update(); end
  def needs_update=(str_); end
end
