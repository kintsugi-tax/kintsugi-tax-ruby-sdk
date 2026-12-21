# Tenanted.Connections

## Overview

### Available Operations

* [list_connections_connections_get](#list_connections_connections_get) - List connections
* [enable_tax_collection_connections_conn_id_enable_tax_collection_post](#enable_tax_collection_connections_conn_id_enable_tax_collection_post) - Enable tax collection on a connection

## list_connections_connections_get

List connections across every organization your credential can access (portfolio-wide), keyset-paginated. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor` to page forward; `hasMore` is false on the last page. Each connection maps a platform entity (`platformEntityId`) to an organization (`organizationId`), so an integration can discover which entity belongs to which org. Optionally narrow with `status` / `source` and order with `sort` / `order`; a cursor is only valid for the sort, the filters, AND the organization scope it was issued under -- change any of them and start again from the first page.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_connections_connections_get" method="get" path="/connections" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListConnectionsConnectionsGetRequest.new(
  status: 'ACTIVE,CONNECTION_ERROR',
  source: 'SHOPIFY,QUICKBOOKS',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.connections.list_connections_connections_get(request: req, security: Models::Ops::ListConnectionsConnectionsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                            | Type                                                                                                                 | Required                                                                                                             | Description                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                            | [Models::Ops::ListConnectionsConnectionsGetRequest](../../models/operations/listconnectionsconnectionsgetrequest.md) | :heavy_check_mark:                                                                                                   | The request object to use for the request.                                                                           |
| `security`                                                                                                           | [Models::Ops::ListConnectionsConnectionsGetSecurity](../../models/ops/listconnectionsconnectionsgetsecurity.md)      | :heavy_check_mark:                                                                                                   | The security requirements to use for the request.                                                                    |

### Response

**[T.nilable(Models::Tenanted::ConnectionPage)](../../models/operations/connectionpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## enable_tax_collection_connections_conn_id_enable_tax_collection_post

Enable tax calculation (L2) on a connection. A no-op that returns the connection's settings unchanged if it is already enabled. Returns 400 if the connection is not ready for tax calculation or has opted out of tax collection, or if the connected platform needs a setting changed first, such as a missing Saleor app permission. Returns 403 if the connection is an Ordway connection your credential is not permitted to enable L2 on. Returns 404 if the connection does not exist or belongs to an organization your credential cannot access. A multi-org credential must send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector, or gets a 400. Returns 503 if a per-connector tax-provisioning call fails, or while another tax change for the same Saleor store is running; retrying may succeed. The optional body takes `viaL2Checklist` and `requestId`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="enable_tax_collection_connections__conn_id__enable_tax_collection_post" method="post" path="/connections/{conn_id}/enable-tax-collection" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::EnableTaxCollectionConnectionsConnIdEnableTaxCollectionPostRequest.new(
  conn_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  connection_tax_collection_request: Models::Tenanted::ConnectionTaxCollectionRequest.new(
    request_id: 'b3f2c1a0-1e2d-4a3b-9c8d-7e6f5a4b3c2d'
  )
)
res = s.tenanted.connections.enable_tax_collection_connections_conn_id_enable_tax_collection_post(request: req, security: Models::Ops::EnableTaxCollectionConnectionsConnIdEnableTaxCollectionPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                        | Type                                                                                                                                                                             | Required                                                                                                                                                                         | Description                                                                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                        | [Models::Ops::EnableTaxCollectionConnectionsConnIdEnableTaxCollectionPostRequest](../../models/operations/enabletaxcollectionconnectionsconnidenabletaxcollectionpostrequest.md) | :heavy_check_mark:                                                                                                                                                               | The request object to use for the request.                                                                                                                                       |
| `security`                                                                                                                                                                       | [Models::Ops::EnableTaxCollectionConnectionsConnIdEnableTaxCollectionPostSecurity](../../models/ops/enabletaxcollectionconnectionsconnidenabletaxcollectionpostsecurity.md)      | :heavy_check_mark:                                                                                                                                                               | The security requirements to use for the request.                                                                                                                                |

### Response

**[T.nilable(Models::Tenanted::ConnectionSettings)](../../models/operations/connectionsettings.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |