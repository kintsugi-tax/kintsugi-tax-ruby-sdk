# Tenanted.Products

## Overview

### Available Operations

* [create_product_products_post](#create_product_products_post) - Create a product
* [list_products_products_get](#list_products_products_get) - List products
* [bulk_approve_products_products_bulk_approve_post](#bulk_approve_products_products_bulk_approve_post) - Approve partially-approved products in bulk
* [list_product_categories_products_categories_get](#list_product_categories_products_categories_get) - List the product category catalog
* [get_product_products_product_id_get](#get_product_products_product_id_get) - Get a product by id
* [update_product_products_product_id_patch](#update_product_products_product_id_patch) - Update a product
* [archive_product_products_product_id_delete](#archive_product_products_product_id_delete) - Archive a product

## create_product_products_post

Create a product in the resolved organization. Idempotent on `externalId` and `source`: sending the same values again returns the existing product unchanged and responds `200` instead of creating a duplicate. If the match is a product you previously deleted, it is restored (not duplicated) so its tax history stays attached to it; a restored product re-enters classification and its `status` returns to `PENDING`, so it is not used in tax calculation until it is approved again. The product is not otherwise updated by this call; use `PATCH /products/{productId}` to update. `source` accepts only the curated public values. `status` does not accept ARCHIVED; archive an existing product with `DELETE /products/{productId}`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_product_products_post" method="post" path="/products" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateProductProductsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  product_create: Models::Tenanted::ProductCreate.new(
    external_id: 'sku-1001',
    name: 'Blue T-Shirt',
    public_product_category_enum: Models::Tenanted::PublicProductCategoryEnum::DIGITAL,
    product_subcategory: 'General Clothing',
    tax_exempt: false,
    source: Models::Tenanted::ProductCreateSource::API
  )
)
res = s.tenanted.products.create_product_products_post(request: req, security: Models::Ops::CreateProductProductsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                    | Type                                                                                                         | Required                                                                                                     | Description                                                                                                  |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                    | [Models::Ops::CreateProductProductsPostRequest](../../models/operations/createproductproductspostrequest.md) | :heavy_check_mark:                                                                                           | The request object to use for the request.                                                                   |
| `security`                                                                                                   | [Models::Ops::CreateProductProductsPostSecurity](../../models/ops/createproductproductspostsecurity.md)      | :heavy_check_mark:                                                                                           | The security requirements to use for the request.                                                            |

### Response

**[T.nilable(Models::Tenanted::Product)](../../models/operations/product.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_products_products_get

List products, keyset-paginated. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Filter with `status`, `source` (comma-separated), `search`, `productCategory` and `productSubcategory`, and sort with `orderBy`/`order`; omit `orderBy` to page in the default id order. Pass `limit` and the opaque `cursor` from a prior response to page. A cursor is only valid for the sort, filters AND organization scope it was issued under, including any selector header: change any of them and start again from the first page.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_products_products_get" method="get" path="/products" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListProductsProductsGetRequest.new(
  status: 'APPROVED,PENDING',
  source: 'SHOPIFY,API',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.products.list_products_products_get(request: req, security: Models::Ops::ListProductsProductsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                | Type                                                                                                     | Required                                                                                                 | Description                                                                                              |
| -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                | [Models::Ops::ListProductsProductsGetRequest](../../models/operations/listproductsproductsgetrequest.md) | :heavy_check_mark:                                                                                       | The request object to use for the request.                                                               |
| `security`                                                                                               | [Models::Ops::ListProductsProductsGetSecurity](../../models/ops/listproductsproductsgetsecurity.md)      | :heavy_check_mark:                                                                                       | The security requirements to use for the request.                                                        |

### Response

**[T.nilable(Models::Tenanted::CursorPageProduct)](../../models/operations/cursorpageproduct.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## bulk_approve_products_products_bulk_approve_post

Approve partially-approved products in one organization, either by naming `productIds` (at most 100) or by `filters`. Provide exactly one of the two: sending both, or neither, returns 400. The approval is atomic: either every matched product is approved or none is. `approvedCount` and `skippedCount` report what actually changed, not how many you asked for. An id that is not partially-approved, does not exist, or belongs to an organization your credential cannot access is counted in `skippedCount`, never approved. Each approved product is marked as manually edited, so a later connector sync skips it. Send the target organization as `Organization-Id` when your credential owns more than one.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="bulk_approve_products_products_bulk_approve_post" method="post" path="/products/bulk-approve" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::BulkApproveProductsProductsBulkApprovePostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  bulk_approve_request: Models::Tenanted::BulkApproveRequest.new(
    product_ids: [
      'prod_1',
      'prod_2',
    ],
    filters: Models::Tenanted::BulkApproveFilters.new(
      product_subcategory: 'General Clothing',
      source: Models::Tenanted::Source::SHOPIFY
    )
  )
)
res = s.tenanted.products.bulk_approve_products_products_bulk_approve_post(request: req, security: Models::Ops::BulkApproveProductsProductsBulkApprovePostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                      | Type                                                                                                                                           | Required                                                                                                                                       | Description                                                                                                                                    |
| ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                      | [Models::Ops::BulkApproveProductsProductsBulkApprovePostRequest](../../models/operations/bulkapproveproductsproductsbulkapprovepostrequest.md) | :heavy_check_mark:                                                                                                                             | The request object to use for the request.                                                                                                     |
| `security`                                                                                                                                     | [Models::Ops::BulkApproveProductsProductsBulkApprovePostSecurity](../../models/ops/bulkapproveproductsproductsbulkapprovepostsecurity.md)      | :heavy_check_mark:                                                                                                                             | The security requirements to use for the request.                                                                                              |

### Response

**[T.nilable(Models::Tenanted::BulkApproveResult)](../../models/operations/bulkapproveresult.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_product_categories_products_categories_get

List every tax category and the subcategory labels valid under it. Use it to build category/subcategory pickers: the `category` and each `label` are the exact values `productCategory` and `productSubcategory` accept on create, update and recategorize. The catalog is the same for every caller.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_product_categories_products_categories_get" method="get" path="/products/categories" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListProductCategoriesProductsCategoriesGetRequest.new
res = s.tenanted.products.list_product_categories_products_categories_get(request: req, security: Models::Ops::ListProductCategoriesProductsCategoriesGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                      | Type                                                                                                                                           | Required                                                                                                                                       | Description                                                                                                                                    |
| ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                      | [Models::Ops::ListProductCategoriesProductsCategoriesGetRequest](../../models/operations/listproductcategoriesproductscategoriesgetrequest.md) | :heavy_check_mark:                                                                                                                             | The request object to use for the request.                                                                                                     |
| `security`                                                                                                                                     | [Models::Ops::ListProductCategoriesProductsCategoriesGetSecurity](../../models/ops/listproductcategoriesproductscategoriesgetsecurity.md)      | :heavy_check_mark:                                                                                                                             | The security requirements to use for the request.                                                                                              |

### Response

**[T.nilable(T::Array[Models::Tenanted::ProductCategory])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_product_products_product_id_get

Fetch a single product by id. Searched across every organization your credential owns, so no selector is needed for a known id.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_product_products__product_id__get" method="get" path="/products/{product_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetProductProductsProductIdGetRequest.new(
  product_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.products.get_product_products_product_id_get(request: req, security: Models::Ops::GetProductProductsProductIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                              | Type                                                                                                                   | Required                                                                                                               | Description                                                                                                            |
| ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                              | [Models::Ops::GetProductProductsProductIdGetRequest](../../models/operations/getproductproductsproductidgetrequest.md) | :heavy_check_mark:                                                                                                     | The request object to use for the request.                                                                             |
| `security`                                                                                                             | [Models::Ops::GetProductProductsProductIdGetSecurity](../../models/ops/getproductproductsproductidgetsecurity.md)      | :heavy_check_mark:                                                                                                     | The security requirements to use for the request.                                                                      |

### Response

**[T.nilable(Models::Tenanted::Product)](../../models/operations/product.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_product_products_product_id_patch

Update a product's editable fields. This is a partial update: only the fields you send change, and any field you omit is left as-is. No field accepts null; null returns 422. `externalId` must stay unique per organization; reusing another product's value returns 409. `productCategory` and `productSubcategory` must resolve to a supported tax code or the request returns 400. `taxExempt` is honored when the category is unchanged; on a recategorize the exemption is derived from the new category and the sent value is ignored. A product on an exempt category stays exempt when the PATCH sends `taxExempt`. A PATCH that changes a field marks the product as manually edited, so a later connector sync skips it. A PATCH that changes nothing does not. `source` is not editable. Returns 404 if the product does not exist, is archived, or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_product_products__product_id__patch" method="patch" path="/products/{product_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdateProductProductsProductIdPatchRequest.new(
  product_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  product_update: Models::Tenanted::ProductUpdate.new(
    external_id: 'sku-1001',
    name: 'Blue T-Shirt',
    product_subcategory: 'General Clothing',
    tax_exempt: false
  )
)
res = s.tenanted.products.update_product_products_product_id_patch(request: req, security: Models::Ops::UpdateProductProductsProductIdPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::UpdateProductProductsProductIdPatchRequest](../../models/operations/updateproductproductsproductidpatchrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |
| `security`                                                                                                                       | [Models::Ops::UpdateProductProductsProductIdPatchSecurity](../../models/ops/updateproductproductsproductidpatchsecurity.md)      | :heavy_check_mark:                                                                                                               | The security requirements to use for the request.                                                                                |

### Response

**[T.nilable(Models::Tenanted::Product)](../../models/operations/product.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## archive_product_products_product_id_delete

Archive a product. It is removed from this API: afterwards it is absent from `GET /products` and returns 404 from every read, exactly as a product that never existed does. The identity stays taken: creating a product again with the same `externalId` and `source` restores this product and returns it with `200`, and a transaction or sync that references the same `externalId` restores it too. Returns 404 if the product does not exist, is already archived, or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="archive_product_products__product_id__delete" method="delete" path="/products/{product_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ArchiveProductProductsProductIdDeleteRequest.new(
  product_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.products.archive_product_products_product_id_delete(request: req, security: Models::Ops::ArchiveProductProductsProductIdDeleteSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))


```

### Parameters

| Parameter                                                                                                                            | Type                                                                                                                                 | Required                                                                                                                             | Description                                                                                                                          |
| ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                            | [Models::Ops::ArchiveProductProductsProductIdDeleteRequest](../../models/operations/archiveproductproductsproductiddeleterequest.md) | :heavy_check_mark:                                                                                                                   | The request object to use for the request.                                                                                           |
| `security`                                                                                                                           | [Models::Ops::ArchiveProductProductsProductIdDeleteSecurity](../../models/ops/archiveproductproductsproductiddeletesecurity.md)      | :heavy_check_mark:                                                                                                                   | The security requirements to use for the request.                                                                                    |

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |