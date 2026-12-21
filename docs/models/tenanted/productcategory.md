# ProductCategory

A top-level tax category and the subcategories valid under it.


## Fields

| Field                                                                                           | Type                                                                                            | Required                                                                                        | Description                                                                                     |
| ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| `public_product_category_enum`                                                                  | [Models::Tenanted::PublicProductCategoryEnum](../../models/shared/publicproductcategoryenum.md) | :heavy_check_mark:                                                                              | Top-level tax category for a product.                                                           |
| `subcategories`                                                                                 | T::Array<[Models::Tenanted::ProductSubcategory](../../models/shared/productsubcategory.md)>     | :heavy_check_mark:                                                                              | Subcategories valid under this category. Never empty.                                           |