# Filings

## Overview

### Available Operations

* [get_filings_v1_filings_get](#get_filings_v1_filings_get) - Get filings
* [create_back_filing_request_v1_filings_back_filing_request_post](#create_back_filing_request_v1_filings_back_filing_request_post) - Create back filing request
* [get_back_filing_request_options_v1_filings_back_filing_request_options_get](#get_back_filing_request_options_v1_filings_back_filing_request_options_get) - Get back filing request options
* [get_current_back_filing_terms_v1_filings_back_filing_terms_current_get](#get_current_back_filing_terms_v1_filings_back_filing_terms_current_get) - Get current back filing terms
* [get_filings_by_registration_id_v1_filings_registration_registration_id_get](#get_filings_by_registration_id_v1_filings_registration_registration_id_get) - Get filings by registration id
* [get_filing_by_id_v1_filings_filing_id_get](#get_filing_by_id_v1_filings_filing_id_get) - Get filing by id
* [approve_filing_v1_filings_filing_id_approve_put](#approve_filing_v1_filings_filing_id_approve_put) - Approve filing

## get_filings_v1_filings_get

The Get Filings API retrieves a paginated list of filings based on
    filters such as dates, jurisdiction, Country, status, etc. This helps track
    and manage tax filings efficiently across multiple jurisdictions.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_filings_v1_filings_get" method="get" path="/v1/filings" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetFilingsV1FilingsGetRequest.new(
  status_in: 'FILED,FILING,SUBMITTED,UNFILED,PAUSED,CANCELLED,ISSUE,SKIPPED',
  start_date: Date.parse('2024-01-01'),
  end_date: Date.parse('2024-12-31'),
  date_filed_gte: Date.parse('2024-01-01'),
  date_filed_lte: Date.parse('2024-12-31'),
  order_by: 'status,start_date,end_date,amount',
  state_code: 'CA',
  country_code: [
    'U',
    'S',
  ],
  filing_category_in: 'REGULAR',
  tax_type_in: 'SALES_TAX,USE_TAX',
  x_organization_id: 'org_12345'
)
res = s.filings.get_filings_v1_filings_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                              | Type                                                                                                   | Required                                                                                               | Description                                                                                            |
| ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| `request`                                                                                              | [Models::Ops::GetFilingsV1FilingsGetRequest](../../models/operations/getfilingsv1filingsgetrequest.md) | :heavy_check_mark:                                                                                     | The request object to use for the request.                                                             |

### Response

**[T.nilable(Models::V1::PageFilingRead)](../../models/operations/pagefilingread.md)**

### Errors

| Error Type                                                    | Status Code                                                   | Content Type                                                  |
| ------------------------------------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------- |
| Models::V1::ErrorResponse                                     | 401, 404                                                      | application/json                                              |
| Models::V1::BackendSrcFilingsResponsesValidationErrorResponse | 422                                                           | application/json                                              |
| Models::V1::ErrorResponse                                     | 500                                                           | application/json                                              |
| Errors::APIError                                              | 4XX, 5XX                                                      | \*/\*                                                         |

## create_back_filing_request_v1_filings_back_filing_request_post

Create unapproved BACK_FILING rows for requested in-bounds periods.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_back_filing_request_v1_filings_back_filing_request_post" method="post" path="/v1/filings/back-filing-request" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateBackFilingRequestV1FilingsBackFilingRequestPostRequest.new(
  x_organization_id: '<id>',
  back_filing_request_create: Models::V1::BackFilingRequestCreate.new(
    requests: [
      Models::V1::BackFilingRequestRegistrationInput.new(
        registration_id: '<id>',
        periods: [
          Models::V1::BackFilingRequestPeriodInput.new(
            start_date: Date.parse('2026-03-03'),
            end_date: Date.parse('2026-08-19')
          ),
        ]
      ),
    ]
  )
)
res = s.filings.create_back_filing_request_v1_filings_back_filing_request_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                            | Type                                                                                                                                                                 | Required                                                                                                                                                             | Description                                                                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                            | [Models::Ops::CreateBackFilingRequestV1FilingsBackFilingRequestPostRequest](../../models/operations/createbackfilingrequestv1filingsbackfilingrequestpostrequest.md) | :heavy_check_mark:                                                                                                                                                   | The request object to use for the request.                                                                                                                           |

### Response

**[T.nilable(Models::V1::BackFilingRequestCreateResponse)](../../models/operations/backfilingrequestcreateresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_back_filing_request_options_v1_filings_back_filing_request_options_get

Eligible US registrations and periods for a customer back-filing request.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_back_filing_request_options_v1_filings_back_filing_request_options_get" method="get" path="/v1/filings/back-filing-request/options" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetBackFilingRequestOptionsV1FilingsBackFilingRequestOptionsGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.filings.get_back_filing_request_options_v1_filings_back_filing_request_options_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                | Type                                                                                                                                                                                     | Required                                                                                                                                                                                 | Description                                                                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                | [Models::Ops::GetBackFilingRequestOptionsV1FilingsBackFilingRequestOptionsGetRequest](../../models/operations/getbackfilingrequestoptionsv1filingsbackfilingrequestoptionsgetrequest.md) | :heavy_check_mark:                                                                                                                                                                       | The request object to use for the request.                                                                                                                                               |

### Response

**[T.nilable(Models::V1::BackFilingRequestOptionsResponse)](../../models/operations/backfilingrequestoptionsresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_current_back_filing_terms_v1_filings_back_filing_terms_current_get

Current back filing terms shown before BACK_FILING approval.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_current_back_filing_terms_v1_filings_back_filing_terms_current_get" method="get" path="/v1/filings/back-filing-terms/current" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetCurrentBackFilingTermsV1FilingsBackFilingTermsCurrentGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.filings.get_current_back_filing_terms_v1_filings_back_filing_terms_current_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                        | Type                                                                                                                                                                             | Required                                                                                                                                                                         | Description                                                                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                        | [Models::Ops::GetCurrentBackFilingTermsV1FilingsBackFilingTermsCurrentGetRequest](../../models/operations/getcurrentbackfilingtermsv1filingsbackfilingtermscurrentgetrequest.md) | :heavy_check_mark:                                                                                                                                                               | The request object to use for the request.                                                                                                                                       |

### Response

**[T.nilable(Models::V1::BackFilingTermsRead)](../../models/operations/backfilingtermsread.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_filings_by_registration_id_v1_filings_registration_registration_id_get

The Get Filings By Registration ID API
    retrieves all filings
    associated with a specific registration ID. This allows users to query detailed
    filing information tied to
    a specific registration record.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_filings_by_registration_id_v1_filings_registration__registration_id__get" method="get" path="/v1/filings/registration/{registration_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetFilingsByRegistrationIdV1FilingsRegistrationRegistrationIdGetRequest.new(
  registration_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.filings.get_filings_by_registration_id_v1_filings_registration_registration_id_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                  | Type                                                                                                                                                                                       | Required                                                                                                                                                                                   | Description                                                                                                                                                                                |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                                  | [Models::Ops::GetFilingsByRegistrationIdV1FilingsRegistrationRegistrationIdGetRequest](../../models/operations/getfilingsbyregistrationidv1filingsregistrationregistrationidgetrequest.md) | :heavy_check_mark:                                                                                                                                                                         | The request object to use for the request.                                                                                                                                                 |

### Response

**[T.nilable(Models::V1::PageFilingRead)](../../models/operations/pagefilingread.md)**

### Errors

| Error Type                                                    | Status Code                                                   | Content Type                                                  |
| ------------------------------------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------- |
| Models::V1::ErrorResponse                                     | 401, 404                                                      | application/json                                              |
| Models::V1::BackendSrcFilingsResponsesValidationErrorResponse | 422                                                           | application/json                                              |
| Models::V1::ErrorResponse                                     | 500                                                           | application/json                                              |
| Errors::APIError                                              | 4XX, 5XX                                                      | \*/\*                                                         |

## get_filing_by_id_v1_filings_filing_id_get

This API retrieves detailed information about a specific
    filing using its unique identifier (filing_id).

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_filing_by_id_v1_filings__filing_id__get" method="get" path="/v1/filings/{filing_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetFilingByIdV1FilingsFilingIdGetRequest.new(
  filing_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.filings.get_filing_by_id_v1_filings_filing_id_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                    | Type                                                                                                                         | Required                                                                                                                     | Description                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                    | [Models::Ops::GetFilingByIdV1FilingsFilingIdGetRequest](../../models/operations/getfilingbyidv1filingsfilingidgetrequest.md) | :heavy_check_mark:                                                                                                           | The request object to use for the request.                                                                                   |

### Response

**[T.nilable(Models::V1::FilingDetailsRead)](../../models/operations/filingdetailsread.md)**

### Errors

| Error Type                                                    | Status Code                                                   | Content Type                                                  |
| ------------------------------------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------- |
| Models::V1::ErrorResponse                                     | 401, 404                                                      | application/json                                              |
| Models::V1::BackendSrcFilingsResponsesValidationErrorResponse | 422                                                           | application/json                                              |
| Models::V1::ErrorResponse                                     | 500                                                           | application/json                                              |
| Errors::APIError                                              | 4XX, 5XX                                                      | \*/\*                                                         |

## approve_filing_v1_filings_filing_id_approve_put

Approve a specific filing by its ID. Returns 409 while the filing is being recalculated or updated; retry the request.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="approve_filing_v1_filings__filing_id__approve_put" method="put" path="/v1/filings/{filing_id}/approve" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::ApproveFilingV1FilingsFilingIdApprovePutRequest.new(
  filing_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.filings.approve_filing_v1_filings_filing_id_approve_put(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                  | Type                                                                                                                                       | Required                                                                                                                                   | Description                                                                                                                                |
| ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                  | [Models::Ops::ApproveFilingV1FilingsFilingIdApprovePutRequest](../../models/operations/approvefilingv1filingsfilingidapproveputrequest.md) | :heavy_check_mark:                                                                                                                         | The request object to use for the request.                                                                                                 |

### Response

**[T.nilable(Models::V1::FilingRead)](../../models/operations/filingread.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::ErrorResponse       | 409                             | application/json                |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |