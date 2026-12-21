# typed: true
# frozen_string_literal: true


class KintsugiSDK::Models::Tenanted::ProductCategory
  extend ::Crystalline::MetadataFields::ClassMethods
end


class KintsugiSDK::Models::Tenanted::ProductCategory
  def public_product_category_enum(); end
  def public_product_category_enum=(str_); end
  def subcategories(); end
  def subcategories=(str_); end
end
