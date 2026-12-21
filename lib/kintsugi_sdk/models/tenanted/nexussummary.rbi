# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::NexusSummary
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::NexusSummary
  def id(); end
  def id=(str_); end
  def organization_id(); end
  def organization_id=(str_); end
  def country_code(); end
  def country_code=(str_); end
  def state_code(); end
  def state_code=(str_); end
  def state_name(); end
  def state_name=(str_); end
  def public_nexus_status_enum(); end
  def public_nexus_status_enum=(str_); end
  def public_nexus_type_enum(); end
  def public_nexus_type_enum=(str_); end
  def public_nexus_tax_type_enum(); end
  def public_nexus_tax_type_enum=(str_); end
  def public_sales_or_transactions_enum(); end
  def public_sales_or_transactions_enum=(str_); end
  def public_period_model_enum(); end
  def public_period_model_enum=(str_); end
  def currency(); end
  def currency=(str_); end
  def sales_threshold(); end
  def sales_threshold=(str_); end
  def transaction_count(); end
  def transaction_count=(str_); end
  def transactions_amount(); end
  def transactions_amount=(str_); end
  def economic_nexus_met(); end
  def economic_nexus_met=(str_); end
  def physical_nexus_met(); end
  def physical_nexus_met=(str_); end
  def collected_tax_nexus_met(); end
  def collected_tax_nexus_met=(str_); end
  def tax_liability(); end
  def tax_liability=(str_); end
  def imported_tax_liability(); end
  def imported_tax_liability=(str_); end
  def is_currently_disregarded(); end
  def is_currently_disregarded=(str_); end
  def disregarded_nexus_types(); end
  def disregarded_nexus_types=(str_); end
  def is_vda_eligible(); end
  def is_vda_eligible=(str_); end
  def vda_eligible(); end
  def vda_eligible=(str_); end
  def requires_ior_number_to_register(); end
  def requires_ior_number_to_register=(str_); end
  def ior_opt_out_eligible(); end
  def ior_opt_out_eligible=(str_); end
  def created_at(); end
  def created_at=(str_); end
  def has_periods(); end
  def has_periods=(str_); end
  def organization_name(); end
  def organization_name=(str_); end
  def locality(); end
  def locality=(str_); end
  def transactions_threshold(); end
  def transactions_threshold=(str_); end
  def economic_nexus_met_date(); end
  def economic_nexus_met_date=(str_); end
  def physical_nexus_met_date(); end
  def physical_nexus_met_date=(str_); end
  def collected_tax_nexus_met_date(); end
  def collected_tax_nexus_met_date=(str_); end
  def nexus_met_date(); end
  def nexus_met_date=(str_); end
  def disregarded_at(); end
  def disregarded_at=(str_); end
  def updated_at(); end
  def updated_at=(str_); end
  def registration(); end
  def registration=(str_); end
  def periods(); end
  def periods=(str_); end
end
