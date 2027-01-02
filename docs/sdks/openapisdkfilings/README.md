# Tenanted.Filings

## Overview

### Available Operations

* [list_filings_filings_get](#list_filings_filings_get) - List filings
* [create_back_filing_request_filings_back_filing_request_post](#create_back_filing_request_filings_back_filing_request_post) - Request back-filings
* [get_back_filing_request_options_filings_back_filing_request_options_get](#get_back_filing_request_options_filings_back_filing_request_options_get) - List back-filing request options
* [get_back_filing_terms_filings_back_filing_terms_current_get](#get_back_filing_terms_filings_back_filing_terms_current_get) - Get the current back-filing terms
* [get_filings_summary_filings_summary_get](#get_filings_summary_filings_summary_get) - Summarize filings
* [get_filing_filings_filing_id_get](#get_filing_filings_filing_id_get) - Get a filing by id
* [approve_filing_filings_filing_id_approve_post](#approve_filing_filings_filing_id_approve_post) - Approve a filing
* [get_payment_instructions_filings_filing_id_payment_instructions_get](#get_payment_instructions_filings_filing_id_payment_instructions_get) - Get a filing's payment instructions

## list_filings_filings_get

List filings, keyset-paginated. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Every list filter takes a comma-separated list and matches any of the values you send. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor`/`previousCursor` to page. Pass `search` to match organization name, state name or state code. Pass `sort` and `order` to order the list; omit `sort` to keep the default order. None of the sort keys is index-backed, so sorting a large scope sorts the whole matching set. Pass `expand=salesBreakdown`, `expand=vatRecovery`, `expand=artifacts` and/or `expand=preparedReturn` to embed those buckets on each row; omitted otherwise. A cursor is only valid for the sort, the filters, the search AND the organization scope it was issued under; change any of them and start again from the first page. `expand` does not affect which filings are returned, so a cursor stays valid whether or not you pass it. Filings marked do-not-file (skipped under an organization or registration do-not-file setting) are excluded from this list and from the summary counts.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_filings_filings_get" method="get" path="/filings" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListFilingsFilingsGetRequest.new(
  status: 'UNFILED,FILING',
  country_code: 'US,CA',
  state_code: 'CA,NY',
  filing_category: 'REGULAR,BACK_FILING',
  tax_type: 'SALES_TAX',
  managed_by: 'PARTNER',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.list_filings_filings_get(request: req, security: Models::Ops::ListFilingsFilingsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                            | Type                                                                                                 | Required                                                                                             | Description                                                                                          |
| ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `request`                                                                                            | [Models::Ops::ListFilingsFilingsGetRequest](../../models/operations/listfilingsfilingsgetrequest.md) | :heavy_check_mark:                                                                                   | The request object to use for the request.                                                           |
| `security`                                                                                           | [Models::Ops::ListFilingsFilingsGetSecurity](../../models/ops/listfilingsfilingsgetsecurity.md)      | :heavy_check_mark:                                                                                   | The security requirements to use for the request.                                                    |

### Response

**[T.nilable(Models::Tenanted::FilingPage)](../../models/operations/filingpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## create_back_filing_request_filings_back_filing_request_post

Create unapproved BACK_FILING rows for the requested registrations and periods. Send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to say which organization to create them in; the periods must be within the eligible options from `GET /filings/backFilingRequest/options`. Returns 404 when a registration is not visible, 400 when a requested period is invalid or out of bounds, 403 PLAN_UPGRADE_REQUIRED when the organization is on a free plan, and 403 FORBIDDEN when the organization's plan does not include managed filings.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_back_filing_request_filings_backFilingRequest_post" method="post" path="/filings/backFilingRequest" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateBackFilingRequestFilingsBackFilingRequestPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  back_filing_request_create: Models::Tenanted::BackFilingRequestCreate.new(
    requests: []
  )
)
res = s.tenanted.filings.create_back_filing_request_filings_back_filing_request_post(request: req, security: Models::Ops::CreateBackFilingRequestFilingsBackFilingRequestPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                        | Type                                                                                                                                                             | Required                                                                                                                                                         | Description                                                                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                        | [Models::Ops::CreateBackFilingRequestFilingsBackFilingRequestPostRequest](../../models/operations/createbackfilingrequestfilingsbackfilingrequestpostrequest.md) | :heavy_check_mark:                                                                                                                                               | The request object to use for the request.                                                                                                                       |
| `security`                                                                                                                                                       | [Models::Ops::CreateBackFilingRequestFilingsBackFilingRequestPostSecurity](../../models/ops/createbackfilingrequestfilingsbackfilingrequestpostsecurity.md)      | :heavy_check_mark:                                                                                                                                               | The security requirements to use for the request.                                                                                                                |

### Response

**[T.nilable(Models::Tenanted::BackFilingRequestResult)](../../models/operations/backfilingrequestresult.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_back_filing_request_options_filings_back_filing_request_options_get

List the registrations and open periods eligible for a customer back-filing request, across every organization your credential owns; send an `Organization-Id` selector to narrow to one. An organization with nothing eligible contributes no registrations rather than failing the read.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_back_filing_request_options_filings_backFilingRequest_options_get" method="get" path="/filings/backFilingRequest/options" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetBackFilingRequestOptionsFilingsBackFilingRequestOptionsGetRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.get_back_filing_request_options_filings_back_filing_request_options_get(request: req, security: Models::Ops::GetBackFilingRequestOptionsFilingsBackFilingRequestOptionsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                            | Type                                                                                                                                                                                 | Required                                                                                                                                                                             | Description                                                                                                                                                                          |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                            | [Models::Ops::GetBackFilingRequestOptionsFilingsBackFilingRequestOptionsGetRequest](../../models/operations/getbackfilingrequestoptionsfilingsbackfilingrequestoptionsgetrequest.md) | :heavy_check_mark:                                                                                                                                                                   | The request object to use for the request.                                                                                                                                           |
| `security`                                                                                                                                                                           | [Models::Ops::GetBackFilingRequestOptionsFilingsBackFilingRequestOptionsGetSecurity](../../models/ops/getbackfilingrequestoptionsfilingsbackfilingrequestoptionsgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                                   | The security requirements to use for the request.                                                                                                                                    |

### Response

**[T.nilable(Models::Tenanted::BackFilingRequestOptions)](../../models/operations/backfilingrequestoptions.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_back_filing_terms_filings_back_filing_terms_current_get

Return the current back-filing terms shown before approving a BACK_FILING. This is global reference data, but a valid credential is still required. Returns 404 when no terms are published.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_back_filing_terms_filings_backFilingTerms_current_get" method="get" path="/filings/backFilingTerms/current" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetBackFilingTermsFilingsBackFilingTermsCurrentGetRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.get_back_filing_terms_filings_back_filing_terms_current_get(request: req, security: Models::Ops::GetBackFilingTermsFilingsBackFilingTermsCurrentGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                      | Type                                                                                                                                                           | Required                                                                                                                                                       | Description                                                                                                                                                    |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                      | [Models::Ops::GetBackFilingTermsFilingsBackFilingTermsCurrentGetRequest](../../models/operations/getbackfilingtermsfilingsbackfilingtermscurrentgetrequest.md) | :heavy_check_mark:                                                                                                                                             | The request object to use for the request.                                                                                                                     |
| `security`                                                                                                                                                     | [Models::Ops::GetBackFilingTermsFilingsBackFilingTermsCurrentGetSecurity](../../models/ops/getbackfilingtermsfilingsbackfilingtermscurrentgetsecurity.md)      | :heavy_check_mark:                                                                                                                                             | The security requirements to use for the request.                                                                                                              |

### Response

**[T.nilable(Models::Tenanted::BackFilingTerms)](../../models/operations/backfilingterms.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_filings_summary_filings_summary_get

Count filings by lifecycle status and total the scope's tax across every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. A status with no filings is omitted rather than reported as zero. Pass `managedBy` to count only the filings that one party files. For a portfolio caller, `managedBy=PARTNER` counts only the filings that one of the caller's portfolios files. A portfolio caller whose portfolios all fail the plan check gets 403 when only `PARTNER` is sent.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_filings_summary_filings_summary_get" method="get" path="/filings/summary" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetFilingsSummaryFilingsSummaryGetRequest.new(
  managed_by: 'PARTNER',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.get_filings_summary_filings_summary_get(request: req, security: Models::Ops::GetFilingsSummaryFilingsSummaryGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                      | Type                                                                                                                           | Required                                                                                                                       | Description                                                                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                      | [Models::Ops::GetFilingsSummaryFilingsSummaryGetRequest](../../models/operations/getfilingssummaryfilingssummarygetrequest.md) | :heavy_check_mark:                                                                                                             | The request object to use for the request.                                                                                     |
| `security`                                                                                                                     | [Models::Ops::GetFilingsSummaryFilingsSummaryGetSecurity](../../models/ops/getfilingssummaryfilingssummarygetsecurity.md)      | :heavy_check_mark:                                                                                                             | The security requirements to use for the request.                                                                              |

### Response

**[T.nilable(Models::Tenanted::FilingsSummary)](../../models/operations/filingssummary.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_filing_filings_filing_id_get

Fetch a single filing by id. Searched across every organization your credential owns, so no selector is needed for a known id. Pass `expand=salesBreakdown`, `expand=vatRecovery`, `expand=artifacts` and/or `expand=preparedReturn` to embed those buckets; omitted otherwise. Returns 404 if the filing does not exist or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_filing_filings__filing_id__get" method="get" path="/filings/{filing_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetFilingFilingsFilingIdGetRequest.new(
  filing_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.get_filing_filings_filing_id_get(request: req, security: Models::Ops::GetFilingFilingsFilingIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                        | [Models::Ops::GetFilingFilingsFilingIdGetRequest](../../models/operations/getfilingfilingsfilingidgetrequest.md) | :heavy_check_mark:                                                                                               | The request object to use for the request.                                                                       |
| `security`                                                                                                       | [Models::Ops::GetFilingFilingsFilingIdGetSecurity](../../models/ops/getfilingfilingsfilingidgetsecurity.md)      | :heavy_check_mark:                                                                                               | The security requirements to use for the request.                                                                |

### Response

**[T.nilable(Models::Tenanted::Filing)](../../models/operations/filing.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## approve_filing_filings_filing_id_approve_post

Approve a filing, moving it into the FILING lifecycle and locking its transactions. Requires an ADMIN or OWNER credential; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to say which organization it belongs to. Approving a BACK_FILING with published terms requires `backFilingTermsId`. Pass `autoFile: true` to also turn on the organization's auto-file setting as part of the approval (applied only after it succeeds); omit it to leave the setting unchanged.

Approving a filing that is not UNFILED or PAUSED is a no-op and returns the filing unchanged. Returns 404 if the filing does not exist or belongs to an organization your credential cannot access, 403 if its jurisdiction is not enabled, 403 PLAN_UPGRADE_REQUIRED when the organization is on a free plan, 403 FORBIDDEN when the organization's plan does not include managed filings, 409 `conflict` if a filing already exists for the period, and 409 `recalculation_in_progress` while the filing is being recalculated or updated; retry that one after a moment.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="approve_filing_filings__filing_id__approve_post" method="post" path="/filings/{filing_id}/approve" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ApproveFilingFilingsFilingIdApprovePostRequest.new(
  filing_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.approve_filing_filings_filing_id_approve_post(request: req, security: Models::Ops::ApproveFilingFilingsFilingIdApprovePostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                | Type                                                                                                                                     | Required                                                                                                                                 | Description                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                | [Models::Ops::ApproveFilingFilingsFilingIdApprovePostRequest](../../models/operations/approvefilingfilingsfilingidapprovepostrequest.md) | :heavy_check_mark:                                                                                                                       | The request object to use for the request.                                                                                               |
| `security`                                                                                                                               | [Models::Ops::ApproveFilingFilingsFilingIdApprovePostSecurity](../../models/ops/approvefilingfilingsfilingidapprovepostsecurity.md)      | :heavy_check_mark:                                                                                                                       | The security requirements to use for the request.                                                                                        |

### Response

**[T.nilable(Models::Tenanted::Filing)](../../models/operations/filing.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_payment_instructions_filings_filing_id_payment_instructions_get

Fetch the latest payment instructions sent for a filing whose tax you pay to the tax authority yourself, with every payment receipt uploaded for the filing. Searched across every organization your credential owns, so no selector is needed for a known id. Download a receipt through `GET /attachments/{id}/download`. Returns 404 if the filing does not exist, belongs to an organization your credential cannot access, or has no payment instructions.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_payment_instructions_filings__filing_id__paymentInstructions_get" method="get" path="/filings/{filing_id}/paymentInstructions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetPaymentInstructionsFilingsFilingIdPaymentInstructionsGetRequest.new(
  filing_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.filings.get_payment_instructions_filings_filing_id_payment_instructions_get(request: req, security: Models::Ops::GetPaymentInstructionsFilingsFilingIdPaymentInstructionsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                        | Type                                                                                                                                                                             | Required                                                                                                                                                                         | Description                                                                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                        | [Models::Ops::GetPaymentInstructionsFilingsFilingIdPaymentInstructionsGetRequest](../../models/operations/getpaymentinstructionsfilingsfilingidpaymentinstructionsgetrequest.md) | :heavy_check_mark:                                                                                                                                                               | The request object to use for the request.                                                                                                                                       |
| `security`                                                                                                                                                                       | [Models::Ops::GetPaymentInstructionsFilingsFilingIdPaymentInstructionsGetSecurity](../../models/ops/getpaymentinstructionsfilingsfilingidpaymentinstructionsgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                               | The security requirements to use for the request.                                                                                                                                |

### Response

**[T.nilable(Models::Tenanted::FilingPaymentInstructions)](../../models/operations/filingpaymentinstructions.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |