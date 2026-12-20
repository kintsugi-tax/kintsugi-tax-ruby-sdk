# Tenanted.PhysicalNexus

## Overview

### Available Operations

* [list_physical_nexus](#list_physical_nexus) - List physical presences
* [create_physical_nexus](#create_physical_nexus) - Record a physical presence
* [list_physical_nexus_categories](#list_physical_nexus_categories) - List the physical presence category catalog
* [get_physical_nexus_physical_nexus_physical_nexus_id_get](#get_physical_nexus_physical_nexus_physical_nexus_id_get) - Get a physical presence
* [update_physical_nexus_physical_nexus_physical_nexus_id_patch](#update_physical_nexus_physical_nexus_physical_nexus_id_patch) - Update a physical presence
* [delete_physical_nexus_physical_nexus_physical_nexus_id_delete](#delete_physical_nexus_physical_nexus_physical_nexus_id_delete) - Delete a physical presence

## list_physical_nexus

Returns a keyset page of the physical presences recorded for organizations your credential owns. Defaults to country, then state, then category order; sort with `orderBy`/`order`, and omit `orderBy` to page in that default order. Send `Organization-Id`, `Connection-Id`, or `Entity-Id` to narrow to one organization. A cursor is valid only for the sort, filters and organization scope that issued it.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_physical_nexus" method="get" path="/physical-nexus" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListPhysicalNexusRequest.new(
  country_code: 'US,CA',
  state_code: 'CA,NY',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.physical_nexus.list_physical_nexus(request: req, security: Models::Ops::ListPhysicalNexusSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                    | Type                                                                                         | Required                                                                                     | Description                                                                                  |
| -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `request`                                                                                    | [Models::Ops::ListPhysicalNexusRequest](../../models/operations/listphysicalnexusrequest.md) | :heavy_check_mark:                                                                           | The request object to use for the request.                                                   |
| `security`                                                                                   | [Models::Ops::ListPhysicalNexusSecurity](../../models/ops/listphysicalnexussecurity.md)      | :heavy_check_mark:                                                                           | The security requirements to use for the request.                                            |

### Response

**[T.nilable(Models::Tenanted::PhysicalNexusPage)](../../models/operations/physicalnexuspage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## create_physical_nexus

Record a physical presence in one jurisdiction. Recording a presence can establish nexus there, so the jurisdiction's exposure is recalculated. One record exists per organization, jurisdiction and category: a second create for the same three returns 200. A category the jurisdiction does not accept returns 400; get the accepted set from `GET /physical-nexus/categories`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_physical_nexus" method="post" path="/physical-nexus" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreatePhysicalNexusRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  physical_nexus_create: Models::Tenanted::PhysicalNexusCreate.new(
    country_code: 'US',
    state_code: 'CA',
    public_physical_nexus_category_enum: Models::Tenanted::PublicPhysicalNexusCategoryEnum::DELIVERY_BY_OWN_VEHICLES,
    start_date: Date.parse('2026-01-01'),
    end_date: Date.parse('2026-12-31'),
    external_id: 'hris-4471'
  )
)
res = s.tenanted.physical_nexus.create_physical_nexus(request: req, security: Models::Ops::CreatePhysicalNexusSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                        | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `request`                                                                                        | [Models::Ops::CreatePhysicalNexusRequest](../../models/operations/createphysicalnexusrequest.md) | :heavy_check_mark:                                                                               | The request object to use for the request.                                                       |
| `security`                                                                                       | [Models::Ops::CreatePhysicalNexusSecurity](../../models/ops/createphysicalnexussecurity.md)      | :heavy_check_mark:                                                                               | The security requirements to use for the request.                                                |

### Response

**[T.nilable(Models::Tenanted::PhysicalNexus)](../../models/operations/physicalnexus.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_physical_nexus_categories

List the physical presence categories a jurisdiction accepts. Each `name` is a value `category` accepts on a create or an update, and `isCategoryAssigned` reports whether the organization already records that category in this jurisdiction. Because that flag is organization data, this route needs exactly one organization: send `Organization-Id`, `Connection-Id`, or `Entity-Id` if your credential reaches more than one.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_physical_nexus_categories" method="get" path="/physical-nexus/categories" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListPhysicalNexusCategoriesRequest.new(
  country_code: 'US',
  state_code: 'CA',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.physical_nexus.list_physical_nexus_categories(request: req, security: Models::Ops::ListPhysicalNexusCategoriesSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                        | [Models::Ops::ListPhysicalNexusCategoriesRequest](../../models/operations/listphysicalnexuscategoriesrequest.md) | :heavy_check_mark:                                                                                               | The request object to use for the request.                                                                       |
| `security`                                                                                                       | [Models::Ops::ListPhysicalNexusCategoriesSecurity](../../models/ops/listphysicalnexuscategoriessecurity.md)      | :heavy_check_mark:                                                                                               | The security requirements to use for the request.                                                                |

### Response

**[T.nilable(T::Array[Models::Tenanted::PhysicalNexusCategoryOption])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_physical_nexus_physical_nexus_physical_nexus_id_get

Returns one physical presence. Searches every organization your credential owns, so no selector is needed for a known id. Returns 404 if the record does not exist or is not visible to your credential.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_physical_nexus_physical_nexus__physical_nexus_id__get" method="get" path="/physical-nexus/{physical_nexus_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetPhysicalNexusPhysicalNexusPhysicalNexusIdGetRequest.new(
  physical_nexus_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.physical_nexus.get_physical_nexus_physical_nexus_physical_nexus_id_get(request: req, security: Models::Ops::GetPhysicalNexusPhysicalNexusPhysicalNexusIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                | Type                                                                                                                                                     | Required                                                                                                                                                 | Description                                                                                                                                              |
| -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                | [Models::Ops::GetPhysicalNexusPhysicalNexusPhysicalNexusIdGetRequest](../../models/operations/getphysicalnexusphysicalnexusphysicalnexusidgetrequest.md) | :heavy_check_mark:                                                                                                                                       | The request object to use for the request.                                                                                                               |
| `security`                                                                                                                                               | [Models::Ops::GetPhysicalNexusPhysicalNexusPhysicalNexusIdGetSecurity](../../models/ops/getphysicalnexusphysicalnexusphysicalnexusidgetsecurity.md)      | :heavy_check_mark:                                                                                                                                       | The security requirements to use for the request.                                                                                                        |

### Response

**[T.nilable(Models::Tenanted::PhysicalNexus)](../../models/operations/physicalnexus.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_physical_nexus_physical_nexus_physical_nexus_id_patch

Update a physical presence. A field you omit is left unchanged. Send `endDate` as null to reopen a closed presence; null on any other field returns 422. Changing the category or the dates can change whether the jurisdiction has nexus, so its exposure is recalculated. The jurisdiction itself is not editable: delete the record and create it under the country and state you want. A category the jurisdiction does not accept returns 400, and a category already recorded for this jurisdiction returns 409.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_physical_nexus_physical_nexus__physical_nexus_id__patch" method="patch" path="/physical-nexus/{physical_nexus_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdatePhysicalNexusPhysicalNexusPhysicalNexusIdPatchRequest.new(
  physical_nexus_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  physical_nexus_update: Models::Tenanted::PhysicalNexusUpdate.new(
    start_date: Date.parse('2026-01-01'),
    end_date: Date.parse('2026-12-31')
  )
)
res = s.tenanted.physical_nexus.update_physical_nexus_physical_nexus_physical_nexus_id_patch(request: req, security: Models::Ops::UpdatePhysicalNexusPhysicalNexusPhysicalNexusIdPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                          | Type                                                                                                                                                               | Required                                                                                                                                                           | Description                                                                                                                                                        |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                          | [Models::Ops::UpdatePhysicalNexusPhysicalNexusPhysicalNexusIdPatchRequest](../../models/operations/updatephysicalnexusphysicalnexusphysicalnexusidpatchrequest.md) | :heavy_check_mark:                                                                                                                                                 | The request object to use for the request.                                                                                                                         |
| `security`                                                                                                                                                         | [Models::Ops::UpdatePhysicalNexusPhysicalNexusPhysicalNexusIdPatchSecurity](../../models/ops/updatephysicalnexusphysicalnexusphysicalnexusidpatchsecurity.md)      | :heavy_check_mark:                                                                                                                                                 | The security requirements to use for the request.                                                                                                                  |

### Response

**[T.nilable(Models::Tenanted::PhysicalNexus)](../../models/operations/physicalnexus.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## delete_physical_nexus_physical_nexus_physical_nexus_id_delete

Delete a physical presence. Removing it can end nexus in that jurisdiction, so the jurisdiction's exposure is recalculated. Returns 404 if the record does not exist or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="delete_physical_nexus_physical_nexus__physical_nexus_id__delete" method="delete" path="/physical-nexus/{physical_nexus_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::DeletePhysicalNexusPhysicalNexusPhysicalNexusIdDeleteRequest.new(
  physical_nexus_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.physical_nexus.delete_physical_nexus_physical_nexus_physical_nexus_id_delete(request: req, security: Models::Ops::DeletePhysicalNexusPhysicalNexusPhysicalNexusIdDeleteSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))


```

### Parameters

| Parameter                                                                                                                                                            | Type                                                                                                                                                                 | Required                                                                                                                                                             | Description                                                                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                            | [Models::Ops::DeletePhysicalNexusPhysicalNexusPhysicalNexusIdDeleteRequest](../../models/operations/deletephysicalnexusphysicalnexusphysicalnexusiddeleterequest.md) | :heavy_check_mark:                                                                                                                                                   | The request object to use for the request.                                                                                                                           |
| `security`                                                                                                                                                           | [Models::Ops::DeletePhysicalNexusPhysicalNexusPhysicalNexusIdDeleteSecurity](../../models/ops/deletephysicalnexusphysicalnexusphysicalnexusiddeletesecurity.md)      | :heavy_check_mark:                                                                                                                                                   | The security requirements to use for the request.                                                                                                                    |

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |