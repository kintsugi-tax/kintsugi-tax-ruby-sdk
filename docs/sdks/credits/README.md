# Tenanted.Credits

## Overview

### Available Operations

* [list_credits_credits_get](#list_credits_credits_get) - List credits
* [create_credit_credits_post](#create_credit_credits_post) - Create a credit

## list_credits_credits_get

List credits, keyset-paginated. Covers every organization your credential owns, send an `Organization-Id`, `Connection-Id` or `Entity-Id` header to narrow to one. Filter to one registration's credits with `registrationId`. A cursor is only valid for the filters AND the organization scope it was issued under, including any selector header.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_credits_credits_get" method="get" path="/credits" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListCreditsCreditsGetRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.credits.list_credits_credits_get(request: req, security: Models::Ops::ListCreditsCreditsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                            | Type                                                                                                 | Required                                                                                             | Description                                                                                          |
| ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `request`                                                                                            | [Models::Ops::ListCreditsCreditsGetRequest](../../models/operations/listcreditscreditsgetrequest.md) | :heavy_check_mark:                                                                                   | The request object to use for the request.                                                           |
| `security`                                                                                           | [Models::Ops::ListCreditsCreditsGetSecurity](../../models/ops/listcreditscreditsgetsecurity.md)      | :heavy_check_mark:                                                                                   | The security requirements to use for the request.                                                    |

### Response

**[T.nilable(Models::Tenanted::CreditPage)](../../models/operations/creditpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## create_credit_credits_post

Create a credit against a registration in the given organization. `registrationId` is required and must belong to that organization. The credit `type` and `currency` are derived from the registration, an EU OSS registration produces an IVT credit in EUR (and requires `ossRegistrationCountryId`), any other supported jurisdiction produces an ITC credit in the registration country's currency. A credit for an unsupported jurisdiction is rejected.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_credit_credits_post" method="post" path="/credits" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateCreditCreditsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  credit_create: Models::Tenanted::CreditCreate.new(
    registration_id: '<id>',
    amount: '100.00',
    end_date: Date.parse('2026-12-31')
  )
)
res = s.tenanted.credits.create_credit_credits_post(request: req, security: Models::Ops::CreateCreditCreditsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                | Type                                                                                                     | Required                                                                                                 | Description                                                                                              |
| -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                | [Models::Ops::CreateCreditCreditsPostRequest](../../models/operations/createcreditcreditspostrequest.md) | :heavy_check_mark:                                                                                       | The request object to use for the request.                                                               |
| `security`                                                                                               | [Models::Ops::CreateCreditCreditsPostSecurity](../../models/ops/createcreditcreditspostsecurity.md)      | :heavy_check_mark:                                                                                       | The security requirements to use for the request.                                                        |

### Response

**[T.nilable(Models::Tenanted::Credit)](../../models/operations/credit.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |