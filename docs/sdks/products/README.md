# Products

## Overview

### Available Operations

* [list](#list) - Get products
* [create](#create) - Create product
* [list_categories](#list_categories) - Get product categories
* [get](#get) - Get product by id
* [update](#update) - Update product

## list

Retrieve a paginated list of products based on filters and search query.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_products_v1_products_get" method="get" path="/v1/products" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetProductsV1ProductsGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.products.list(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                  | Type                                                                                                       | Required                                                                                                   | Description                                                                                                |
| ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                  | [Models::Ops::GetProductsV1ProductsGetRequest](../../models/operations/getproductsv1productsgetrequest.md) | :heavy_check_mark:                                                                                         | The request object to use for the request.                                                                 |

### Response

**[T.nilable(Models::V1::PageProductRead)](../../models/operations/pageproductread.md)**

### Errors

| Error Type                                                            | Status Code                                                           | Content Type                                                          |
| --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                             | 401, 404                                                              | application/json                                                      |
| Models::V1::BackendSrcProductsSchemasResponsesValidationErrorResponse | 422                                                                   | application/json                                                      |
| Models::V1::ErrorResponse                                             | 500                                                                   | application/json                                                      |
| Errors::APIError                                                      | 4XX, 5XX                                                              | \*/\*                                                                 |

## create

The Create Product API allows users to manually create a new product
    in the system. This includes specifying product details such as category,
    subcategory, and tax exemption status, etc. You can
    retrieve supported categories and subcategories from the
    [GET /products/categories endpoint](/reference/api/products/get-product-categories),
    or browse the full catalog with descriptions and examples in the
    [Product Categories guide](/docs/guides/product-categories).

    Idempotent on ``(organization_id, external_id, source)`` for connectionless
    creates (CP-4726): a re-POST of an existing identity returns ``200``. A live
    match is unchanged; a previously deleted match is revived (status returns to
    ``PENDING``). Use PUT to update fields.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_product_v1_products_post" method="post" path="/v1/products" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateProductV1ProductsPostRequest.new(
  x_organization_id: 'org_12345',
  product_create_manual: Models::V1::ProductCreateManual.new(
    external_id: 'prod_001',
    name: 'T-shirts',
    description: 'Common items of everyday wearing apparel designed for human use, covering a wide variety of non-specialized garments.',
    product_status_enum: Models::V1::ProductStatusEnum::APPROVED,
    public_product_category_enum: Models::V1::PublicProductCategoryEnum::PHYSICAL,
    product_subcategory: 'General Clothing',
    tax_exempt: false,
    source_enum: Models::V1::SourceEnum::BIGCOMMERCE
  )
)
res = s.products.create(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                        | [Models::Ops::CreateProductV1ProductsPostRequest](../../models/operations/createproductv1productspostrequest.md) | :heavy_check_mark:                                                                                               | The request object to use for the request.                                                                       |

### Response

**[T.nilable(Models::V1::ProductRead)](../../models/operations/productread.md)**

### Errors

| Error Type                                                            | Status Code                                                           | Content Type                                                          |
| --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                             | 401                                                                   | application/json                                                      |
| Models::V1::BackendSrcProductsSchemasResponsesValidationErrorResponse | 422                                                                   | application/json                                                      |
| Models::V1::ErrorResponse                                             | 500                                                                   | application/json                                                      |
| Errors::APIError                                                      | 4XX, 5XX                                                              | \*/\*                                                                 |

## list_categories

The Get Product Categories API retrieves all
    product categories.  This endpoint helps users understand and select the
    appropriate categories for their products.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_product_categories_v1_products_categories_get" method="get" path="/v1/products/categories" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetProductCategoriesV1ProductsCategoriesGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.products.list_categories(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                        | Type                                                                                                                                             | Required                                                                                                                                         | Description                                                                                                                                      |
| ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                        | [Models::Ops::GetProductCategoriesV1ProductsCategoriesGetRequest](../../models/operations/getproductcategoriesv1productscategoriesgetrequest.md) | :heavy_check_mark:                                                                                                                               | The request object to use for the request.                                                                                                       |

### Response

**[T.nilable(T::Array[Models::V1::ProductCategoryRead])](../../models/operations/.md)**

### Errors

| Error Type                                                            | Status Code                                                           | Content Type                                                          |
| --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                             | 401                                                                   | application/json                                                      |
| Models::V1::BackendSrcProductsSchemasResponsesValidationErrorResponse | 422                                                                   | application/json                                                      |
| Models::V1::ErrorResponse                                             | 500                                                                   | application/json                                                      |
| Errors::APIError                                                      | 4XX, 5XX                                                              | \*/\*                                                                 |

## get

The Get Product By ID API retrieves detailed information about
    a single product by its unique ID. This API helps in viewing the specific details
    of a product, including its attributes, status, and categorization.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_product_by_id_v1_products__product_id__get" method="get" path="/v1/products/{product_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetProductByIdV1ProductsProductIdGetRequest.new(
  product_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.products.get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                          | Type                                                                                                                               | Required                                                                                                                           | Description                                                                                                                        |
| ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                          | [Models::Ops::GetProductByIdV1ProductsProductIdGetRequest](../../models/operations/getproductbyidv1productsproductidgetrequest.md) | :heavy_check_mark:                                                                                                                 | The request object to use for the request.                                                                                         |

### Response

**[T.nilable(Models::V1::ProductRead)](../../models/operations/productread.md)**

### Errors

| Error Type                                                            | Status Code                                                           | Content Type                                                          |
| --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                             | 401                                                                   | application/json                                                      |
| Models::V1::BackendSrcProductsSchemasResponsesValidationErrorResponse | 422                                                                   | application/json                                                      |
| Models::V1::ErrorResponse                                             | 500                                                                   | application/json                                                      |
| Errors::APIError                                                      | 4XX, 5XX                                                              | \*/\*                                                                 |

## update

The Update Product API allows users to modify the details of
    an existing product identified by its unique product_id. You can
    retrieve supported categories and subcategories from the
    [GET /products/categories endpoint](/reference/api/products/get-product-categories),
    or browse the full catalog with descriptions and examples in the
    [Product Categories guide](/docs/guides/product-categories)

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_product_v1_products__product_id__put" method="put" path="/v1/products/{product_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::UpdateProductV1ProductsProductIdPutRequest.new(
  product_id: '<id>',
  x_organization_id: 'org_12345',
  request_body: Models::V1::ProductUpdateV2.new(
    name: 'Updated T-Shirt',
    product_status_enum: Models::V1::ProductStatusEnum::APPROVED,
    product_category: 'Physical',
    product_subcategory: 'General Clothing',
    tax_exempt: false,
    external_id: 'prod_001',
    description: 'An updated description for the product',
    classification_failed: false
  )
)
res = s.products.update(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::UpdateProductV1ProductsProductIdPutRequest](../../models/operations/updateproductv1productsproductidputrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |

### Response

**[T.nilable(Models::V1::ProductRead)](../../models/operations/productread.md)**

### Errors

| Error Type                                                            | Status Code                                                           | Content Type                                                          |
| --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                             | 401                                                                   | application/json                                                      |
| Models::V1::BackendSrcProductsSchemasResponsesValidationErrorResponse | 422                                                                   | application/json                                                      |
| Models::V1::ErrorResponse                                             | 500                                                                   | application/json                                                      |
| Errors::APIError                                                      | 4XX, 5XX                                                              | \*/\*                                                                 |