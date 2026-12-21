# Nexus

## Overview

### Available Operations

* [list](#list) - Get nexus for org
* [get_physical_nexus_v1_nexus_physical_nexus_get](#get_physical_nexus_v1_nexus_physical_nexus_get) - Get physical nexus
* [create_physical_nexus_v1_nexus_physical_nexus_post](#create_physical_nexus_v1_nexus_physical_nexus_post) - Create physical nexus
* [get_physical_nexus_categories_v1_nexus_physical_nexus_categories_get](#get_physical_nexus_categories_v1_nexus_physical_nexus_categories_get) - Get physical nexus categories
* [delete_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_delete](#delete_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_delete) - Delete physical nexus
* [update_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_put](#update_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_put) - Update physical nexus
* [get_nexus_details_for_id_v1_nexus_nexus_id_get](#get_nexus_details_for_id_v1_nexus_nexus_id_get) - Get nexus details for id

## list

Get a list of all nexuses for the organization.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_nexus_for_org_v1_nexus_get" method="get" path="/v1/nexus" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetNexusForOrgV1NexusGetRequest.new(
  status_in: 'APPROACHING,NOT_EXPOSED,PENDING_REGISTRATION,EXPOSED,APPROACHING,REGISTERED',
  order_by: 'state_code,country_code',
  x_organization_id: 'org_12345'
)
res = s.nexus.list(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                  | Type                                                                                                       | Required                                                                                                   | Description                                                                                                |
| ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                  | [Models::Ops::GetNexusForOrgV1NexusGetRequest](../../models/operations/getnexusfororgv1nexusgetrequest.md) | :heavy_check_mark:                                                                                         | The request object to use for the request.                                                                 |

### Response

**[T.nilable(T.any(Models::V1::PageNexusResponse, T::Array[Models::V1::NexusResponse]))](../../models/operations/getnexusfororgv1nexusgetresponsegetnexusfororgv1nexusget.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_physical_nexus_v1_nexus_physical_nexus_get

Retrieve a paginated list of
    physical nexuses for a specific organization.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_physical_nexus_v1_nexus_physical_nexus_get" method="get" path="/v1/nexus/physical_nexus" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetPhysicalNexusV1NexusPhysicalNexusGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.nexus.get_physical_nexus_v1_nexus_physical_nexus_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                | Type                                                                                                                                     | Required                                                                                                                                 | Description                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                | [Models::Ops::GetPhysicalNexusV1NexusPhysicalNexusGetRequest](../../models/operations/getphysicalnexusv1nexusphysicalnexusgetrequest.md) | :heavy_check_mark:                                                                                                                       | The request object to use for the request.                                                                                               |

### Response

**[T.nilable(Models::V1::PagePhysicalNexusRead)](../../models/operations/pagephysicalnexusread.md)**

### Errors

| Error Type                                                  | Status Code                                                 | Content Type                                                |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| Models::V1::ErrorResponse                                   | 401, 404                                                    | application/json                                            |
| Models::V1::BackendSrcNexusResponsesValidationErrorResponse | 422                                                         | application/json                                            |
| Models::V1::ErrorResponse                                   | 500                                                         | application/json                                            |
| Errors::APIError                                            | 4XX, 5XX                                                    | \*/\*                                                       |

## create_physical_nexus_v1_nexus_physical_nexus_post

The Create Physical Nexus API allows you to create a new physical
    nexus by specifying its attributes, including the location,
    start date, end date, etc.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_physical_nexus_v1_nexus_physical_nexus_post" method="post" path="/v1/nexus/physical_nexus" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreatePhysicalNexusV1NexusPhysicalNexusPostRequest.new(
  x_organization_id: 'org_12345',
  physical_nexus_create: Models::V1::PhysicalNexusCreate.new(
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'CA',
    start_date: Date.parse('2024-01-01'),
    end_date: Date.parse('2025-01-01'),
    physical_nexus_category: Models::V1::PhysicalNexusCategory::PHYSICAL_BUSINESS_LOCATION,
    external_id: 'ext_ABC123',
    physical_nexus_source: Models::V1::PhysicalNexusSource::USER,
    street_1: '123 Main Street',
    street_2: 'Suite 100',
    city: 'San Francisco',
    postal_code: '94102'
  )
)
res = s.nexus.create_physical_nexus_v1_nexus_physical_nexus_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                        | Type                                                                                                                                             | Required                                                                                                                                         | Description                                                                                                                                      |
| ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                        | [Models::Ops::CreatePhysicalNexusV1NexusPhysicalNexusPostRequest](../../models/operations/createphysicalnexusv1nexusphysicalnexuspostrequest.md) | :heavy_check_mark:                                                                                                                               | The request object to use for the request.                                                                                                       |

### Response

**[T.nilable(Models::V1::PhysicalNexusRead)](../../models/operations/physicalnexusread.md)**

### Errors

| Error Type                                                  | Status Code                                                 | Content Type                                                |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| Models::V1::ErrorResponse                                   | 401                                                         | application/json                                            |
| Models::V1::BackendSrcNexusResponsesValidationErrorResponse | 422                                                         | application/json                                            |
| Models::V1::ErrorResponse                                   | 500                                                         | application/json                                            |
| Errors::APIError                                            | 4XX, 5XX                                                    | \*/\*                                                       |

## get_physical_nexus_categories_v1_nexus_physical_nexus_categories_get

Get physical nexus categories

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_physical_nexus_categories_v1_nexus_physical_nexus_categories_get" method="get" path="/v1/nexus/physical_nexus/categories" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetPhysicalNexusCategoriesV1NexusPhysicalNexusCategoriesGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.nexus.get_physical_nexus_categories_v1_nexus_physical_nexus_categories_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                        | Type                                                                                                                                                                             | Required                                                                                                                                                                         | Description                                                                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                        | [Models::Ops::GetPhysicalNexusCategoriesV1NexusPhysicalNexusCategoriesGetRequest](../../models/operations/getphysicalnexuscategoriesv1nexusphysicalnexuscategoriesgetrequest.md) | :heavy_check_mark:                                                                                                                                                               | The request object to use for the request.                                                                                                                                       |

### Response

**[T.nilable(T::Array[Models::V1::PhysicalNexusCategories])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## delete_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_delete

The Delete Physical Nexus API allows you to remove an existing
    physical nexus by its unique ID.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="delete_physical_nexus_v1_nexus_physical_nexus__physical_nexus_id__delete" method="delete" path="/v1/nexus/physical_nexus/{physical_nexus_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::DeletePhysicalNexusV1NexusPhysicalNexusPhysicalNexusIdDeleteRequest.new(
  physical_nexus_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.nexus.delete_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_delete(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                          | Type                                                                                                                                                                               | Required                                                                                                                                                                           | Description                                                                                                                                                                        |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                          | [Models::Ops::DeletePhysicalNexusV1NexusPhysicalNexusPhysicalNexusIdDeleteRequest](../../models/operations/deletephysicalnexusv1nexusphysicalnexusphysicalnexusiddeleterequest.md) | :heavy_check_mark:                                                                                                                                                                 | The request object to use for the request.                                                                                                                                         |

### Response

**[T.nilable(::Object)](../../models/operations/.md)**

### Errors

| Error Type                                                  | Status Code                                                 | Content Type                                                |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| Models::V1::ErrorResponse                                   | 401, 404                                                    | application/json                                            |
| Models::V1::BackendSrcNexusResponsesValidationErrorResponse | 422                                                         | application/json                                            |
| Models::V1::ErrorResponse                                   | 500                                                         | application/json                                            |
| Errors::APIError                                            | 4XX, 5XX                                                    | \*/\*                                                       |

## update_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_put

The Update Physical Nexus API allows you to modify the details of
    an existing physical nexus by its unique ID.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_physical_nexus_v1_nexus_physical_nexus__physical_nexus_id__put" method="put" path="/v1/nexus/physical_nexus/{physical_nexus_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::UpdatePhysicalNexusV1NexusPhysicalNexusPhysicalNexusIdPutRequest.new(
  physical_nexus_id: '<id>',
  x_organization_id: 'org_12345',
  physical_nexus_update: Models::V1::PhysicalNexusUpdate.new(
    start_date: Date.parse('2024-01-01'),
    end_date: Date.parse('2025-01-01'),
    physical_nexus_category: Models::V1::PhysicalNexusCategory::PHYSICAL_BUSINESS_LOCATION,
    street_1: '123 Main Street',
    street_2: 'Suite 100',
    city: 'San Francisco',
    postal_code: '94102'
  )
)
res = s.nexus.update_physical_nexus_v1_nexus_physical_nexus_physical_nexus_id_put(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                    | Type                                                                                                                                                                         | Required                                                                                                                                                                     | Description                                                                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                    | [Models::Ops::UpdatePhysicalNexusV1NexusPhysicalNexusPhysicalNexusIdPutRequest](../../models/operations/updatephysicalnexusv1nexusphysicalnexusphysicalnexusidputrequest.md) | :heavy_check_mark:                                                                                                                                                           | The request object to use for the request.                                                                                                                                   |

### Response

**[T.nilable(Models::V1::PhysicalNexusRead)](../../models/operations/physicalnexusread.md)**

### Errors

| Error Type                                                  | Status Code                                                 | Content Type                                                |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| Models::V1::ErrorResponse                                   | 401, 404                                                    | application/json                                            |
| Models::V1::BackendSrcNexusResponsesValidationErrorResponse | 422                                                         | application/json                                            |
| Models::V1::ErrorResponse                                   | 500                                                         | application/json                                            |
| Errors::APIError                                            | 4XX, 5XX                                                    | \*/\*                                                       |

## get_nexus_details_for_id_v1_nexus_nexus_id_get

Get details for a specific nexus by its ID.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_nexus_details_for_id_v1_nexus__nexus_id__get" method="get" path="/v1/nexus/{nexus_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetNexusDetailsForIdV1NexusNexusIdGetRequest.new(
  nexus_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.nexus.get_nexus_details_for_id_v1_nexus_nexus_id_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                            | Type                                                                                                                                 | Required                                                                                                                             | Description                                                                                                                          |
| ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                            | [Models::Ops::GetNexusDetailsForIdV1NexusNexusIdGetRequest](../../models/operations/getnexusdetailsforidv1nexusnexusidgetrequest.md) | :heavy_check_mark:                                                                                                                   | The request object to use for the request.                                                                                           |

### Response

**[T.nilable(Models::V1::NexusResponse)](../../models/operations/nexusresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |