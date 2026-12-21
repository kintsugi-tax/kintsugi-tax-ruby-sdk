# Tenanted.Nexus

## Overview

### Available Operations

* [list_nexus](#list_nexus) - List nexus determinations
* [get_nexus_nexus_nexus_id_get](#get_nexus_nexus_nexus_id_get) - Get a nexus determination

## list_nexus

Returns a keyset page of nexus determinations for organizations your credential owns. Send `Organization-Id`, `Connection-Id`, or `Entity-Id` to narrow to one organization. A cursor is valid only for the filters and organization scope that issued it. Each row is lean by default; pass `expand=periods` to embed its period history under `periods`, or get a nexus by ID for typed periods and transaction totals. `hasPeriods` tells a row with history from one without. `registration` embeds the registration that covers the nexus, or `null`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_nexus" method="get" path="/nexus" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListNexusRequest.new(
  status: 'EXPOSED,APPROACHING',
  country_code: 'US,CA',
  state_code: 'CA,NY',
  tax_type: 'SALES_TAX,USE_TAX',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.nexus.list_nexus(request: req, security: Models::Ops::ListNexusSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                    | Type                                                                         | Required                                                                     | Description                                                                  |
| ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| `request`                                                                    | [Models::Ops::ListNexusRequest](../../models/operations/listnexusrequest.md) | :heavy_check_mark:                                                           | The request object to use for the request.                                   |
| `security`                                                                   | [Models::Ops::ListNexusSecurity](../../models/ops/listnexussecurity.md)      | :heavy_check_mark:                                                           | The security requirements to use for the request.                            |

### Response

**[T.nilable(Models::Tenanted::NexusPage)](../../models/operations/nexuspage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_nexus_nexus_nexus_id_get

Returns one nexus determination, including typed period history. Searches every organization your credential owns. Returns 404 if the nexus does not exist or is not visible to your credential.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_nexus_nexus__nexus_id__get" method="get" path="/nexus/{nexus_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetNexusNexusNexusIdGetRequest.new(
  nexus_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.nexus.get_nexus_nexus_nexus_id_get(request: req, security: Models::Ops::GetNexusNexusNexusIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                | Type                                                                                                     | Required                                                                                                 | Description                                                                                              |
| -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                | [Models::Ops::GetNexusNexusNexusIdGetRequest](../../models/operations/getnexusnexusnexusidgetrequest.md) | :heavy_check_mark:                                                                                       | The request object to use for the request.                                                               |
| `security`                                                                                               | [Models::Ops::GetNexusNexusNexusIdGetSecurity](../../models/ops/getnexusnexusnexusidgetsecurity.md)      | :heavy_check_mark:                                                                                       | The security requirements to use for the request.                                                        |

### Response

**[T.nilable(Models::Tenanted::Nexus)](../../models/operations/nexus.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |