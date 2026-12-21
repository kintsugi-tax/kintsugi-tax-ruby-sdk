# Tenanted.TaxEstimations

## Overview

### Available Operations

* [create_tax_estimate_tax_estimations_post](#create_tax_estimate_tax_estimations_post) - Estimate tax on a transaction

## create_tax_estimate_tax_estimations_post

Estimate the tax due on a transaction without recording it. Nothing is stored and the estimate is not retrievable afterwards, so send the same request again to price it again.

The estimate is computed for exactly one organization: send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector, which a credential owning more than one organization must do.

Each line names either an `externalProductId` you have already created or a `productCategory` and `productSubcategory` pair, which is priced without creating a product. An `externalProductId` is unique only within a connection, so when the same id exists in more than one of your connections, send a `Connection-Id` to price against that connection's product; without one an ambiguous id returns 400. Addresses are validated as part of the estimate: an address that cannot be validated returns 400, one in a country Kintsugi does not cover returns 422, and an address-validation outage returns 503.

Tax is only due where an active registration covers the destination, so `hasActiveRegistration` false comes back with every amount at zero. Set `simulateActiveRegistration` to see what the transaction would be taxed at if you were registered there.

### Example Usage: categoryPair

<!-- UsageSnippet language="ruby" operationID="create_tax_estimate_tax_estimations_post" method="post" path="/tax-estimations" example="categoryPair" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateTaxEstimateTaxEstimationsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  tax_estimate_create: Models::Tenanted::TaxEstimateCreate.new(
    external_id: 'txn-1001',
    date: DateTime.iso8601('2026-07-28T12:00:00Z'),
    currency: 'USD',
    addresses: [
      Models::Tenanted::TaxEstimateAddressCreate.new(
        public_estimate_address_type_enum: Models::Tenanted::PublicEstimateAddressTypeEnum::SHIP_TO,
        city: 'Austin',
        state: 'TX',
        postal_code: '78701',
        country_code: 'US'
      ),
    ],
    transaction_items: [
      Models::Tenanted::TaxEstimateItemCreate.new(
        external_id: 'item-1',
        product_category: 'Physical',
        product_subcategory: 'General Clothing',
        quantity: '2',
        amount: '100.00'
      ),
    ]
  )
)
res = s.tenanted.tax_estimations.create_tax_estimate_tax_estimations_post(request: req, security: Models::Ops::CreateTaxEstimateTaxEstimationsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```
### Example Usage: default

<!-- UsageSnippet language="ruby" operationID="create_tax_estimate_tax_estimations_post" method="post" path="/tax-estimations" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateTaxEstimateTaxEstimationsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  tax_estimate_create: Models::Tenanted::TaxEstimateCreate.new(
    external_id: 'txn-1001',
    date: DateTime.iso8601('2026-07-28T12:00:00Z'),
    currency: 'USD',
    customer: Models::Tenanted::TaxEstimateCustomer.new(
      external_id: 'cust-1001',
      country_code: 'US'
    ),
    addresses: [
      Models::Tenanted::TaxEstimateAddressCreate.new(
        public_estimate_address_type_enum: Models::Tenanted::PublicEstimateAddressTypeEnum::SHIP_FROM,
        city: 'Austin',
        state: 'TX',
        postal_code: '78701',
        country_code: 'US'
      ),
    ],
    transaction_items: []
  )
)
res = s.tenanted.tax_estimations.create_tax_estimate_tax_estimations_post(request: req, security: Models::Ops::CreateTaxEstimateTaxEstimationsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```
### Example Usage: existingProduct

<!-- UsageSnippet language="ruby" operationID="create_tax_estimate_tax_estimations_post" method="post" path="/tax-estimations" example="existingProduct" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateTaxEstimateTaxEstimationsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  tax_estimate_create: Models::Tenanted::TaxEstimateCreate.new(
    external_id: 'txn-1001',
    date: DateTime.iso8601('2026-07-28T12:00:00Z'),
    currency: 'USD',
    addresses: [
      Models::Tenanted::TaxEstimateAddressCreate.new(
        public_estimate_address_type_enum: Models::Tenanted::PublicEstimateAddressTypeEnum::SHIP_TO,
        city: 'Austin',
        state: 'TX',
        postal_code: '78701',
        country_code: 'US'
      ),
    ],
    transaction_items: [
      Models::Tenanted::TaxEstimateItemCreate.new(
        external_id: 'item-1',
        external_product_id: 'sku-1001',
        quantity: '2',
        amount: '100.00'
      ),
    ]
  )
)
res = s.tenanted.tax_estimations.create_tax_estimate_tax_estimations_post(request: req, security: Models::Ops::CreateTaxEstimateTaxEstimationsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::CreateTaxEstimateTaxEstimationsPostRequest](../../models/operations/createtaxestimatetaxestimationspostrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |
| `security`                                                                                                                       | [Models::Ops::CreateTaxEstimateTaxEstimationsPostSecurity](../../models/ops/createtaxestimatetaxestimationspostsecurity.md)      | :heavy_check_mark:                                                                                                               | The security requirements to use for the request.                                                                                |

### Response

**[T.nilable(Models::Tenanted::TaxEstimate)](../../models/operations/taxestimate.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |