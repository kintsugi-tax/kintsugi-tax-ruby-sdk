# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::Import
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::Import
  def id(); end
  def id=(str_); end
  def organization_id(); end
  def organization_id=(str_); end
  def source(); end
  def source=(str_); end
  def public_import_type_enum(); end
  def public_import_type_enum=(str_); end
  def public_import_status_enum(); end
  def public_import_status_enum=(str_); end
  def created_at(); end
  def created_at=(str_); end
  def direction(); end
  def direction=(str_); end
  def file_name(); end
  def file_name=(str_); end
  def row_count(); end
  def row_count=(str_); end
  def imported_count(); end
  def imported_count=(str_); end
  def skipped_count(); end
  def skipped_count=(str_); end
  def updated_at(); end
  def updated_at=(str_); end
  def submitted_at(); end
  def submitted_at=(str_); end
  def validation_completed_at(); end
  def validation_completed_at=(str_); end
  def validation_truncated(); end
  def validation_truncated=(str_); end
  def valid_row_count(); end
  def valid_row_count=(str_); end
  def invalid_row_count(); end
  def invalid_row_count=(str_); end
  def ingest_completed_at(); end
  def ingest_completed_at=(str_); end
  def processed_row_count(); end
  def processed_row_count=(str_); end
  def ingested_row_count(); end
  def ingested_row_count=(str_); end
  def failed_row_count(); end
  def failed_row_count=(str_); end
  def ingest_submit_mode(); end
  def ingest_submit_mode=(str_); end
  def failure_reason(); end
  def failure_reason=(str_); end
  def failure_message(); end
  def failure_message=(str_); end
  def has_error_file(); end
  def has_error_file=(str_); end
end
