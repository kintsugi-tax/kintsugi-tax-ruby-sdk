# Tenanted.ExemptionRequests

## Overview

### Available Operations

* [create_exemption_request_exemption_requests_post](#create_exemption_request_exemption_requests_post) - Create an exemption request
* [list_exemption_requests_exemption_requests_get](#list_exemption_requests_exemption_requests_get) - List exemption requests
* [list_exemption_request_certificates_exemption_requests_request_id_certificates_get](#list_exemption_request_certificates_exemption_requests_request_id_certificates_get) - List an exemption request's certificates
* [resend_exemption_request_exemption_requests_request_id_resend_post](#resend_exemption_request_exemption_requests_request_id_resend_post) - Resend an exemption request's upload link

## create_exemption_request_exemption_requests_post

Create an exemption-certificate request in the resolved organization and email the customer at `customerEmail` a link to upload their certificate. `customerId` links the request to a customer in that organization. Returns 403 `plan_upgrade_required` when the organization needs a paid plan, or 403 `forbidden` when its plan does not include exemption certificate management. The returned request starts in status `SENT` with every jurisdiction `PENDING_NO_SUBMISSION`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_exemption_request_exemption_requests_post" method="post" path="/exemption-requests" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateExemptionRequestExemptionRequestsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  exemption_request_create: Models::Tenanted::ExemptionRequestCreate.new(
    customer_id: 'cust_2mNpQr7Ls8f3k',
    customer_email: 'buyer@example.com',
    jurisdictions: [
      'CA',
      'NY',
    ],
    notes_for_customer: 'Please upload your resale certificate.'
  )
)
res = s.tenanted.exemption_requests.create_exemption_request_exemption_requests_post(request: req, security: Models::Ops::CreateExemptionRequestExemptionRequestsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                        | Type                                                                                                                                             | Required                                                                                                                                         | Description                                                                                                                                      |
| ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                        | [Models::Ops::CreateExemptionRequestExemptionRequestsPostRequest](../../models/operations/createexemptionrequestexemptionrequestspostrequest.md) | :heavy_check_mark:                                                                                                                               | The request object to use for the request.                                                                                                       |
| `security`                                                                                                                                       | [Models::Ops::CreateExemptionRequestExemptionRequestsPostSecurity](../../models/ops/createexemptionrequestexemptionrequestspostsecurity.md)      | :heavy_check_mark:                                                                                                                               | The security requirements to use for the request.                                                                                                |

### Response

**[T.nilable(Models::Tenanted::ExemptionRequest)](../../models/operations/exemptionrequest.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_exemption_requests_exemption_requests_get

List exemption requests, newest first. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Optional `status` filters by lifecycle status, and optional `jurisdiction` (a two-letter US state code) returns only requests that include it. Returns an empty list when there are no matching requests.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_exemption_requests_exemption_requests_get" method="get" path="/exemption-requests" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListExemptionRequestsExemptionRequestsGetRequest.new(
  status: 'SENT',
  jurisdiction: 'CA',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.exemption_requests.list_exemption_requests_exemption_requests_get(request: req, security: Models::Ops::ListExemptionRequestsExemptionRequestsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                    | Type                                                                                                                                         | Required                                                                                                                                     | Description                                                                                                                                  |
| -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                    | [Models::Ops::ListExemptionRequestsExemptionRequestsGetRequest](../../models/operations/listexemptionrequestsexemptionrequestsgetrequest.md) | :heavy_check_mark:                                                                                                                           | The request object to use for the request.                                                                                                   |
| `security`                                                                                                                                   | [Models::Ops::ListExemptionRequestsExemptionRequestsGetSecurity](../../models/ops/listexemptionrequestsexemptionrequestsgetsecurity.md)      | :heavy_check_mark:                                                                                                                           | The security requirements to use for the request.                                                                                            |

### Response

**[T.nilable(T::Array[Models::Tenanted::ExemptionRequest])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_exemption_request_certificates_exemption_requests_request_id_certificates_get

List the certificates uploaded against one exemption request, newest first. Searched across every organization your credential owns, so no selector is needed for a known request. Returns an empty list when the request has no certificates, and 404 if the request does not exist or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_exemption_request_certificates_exemption_requests__request_id__certificates_get" method="get" path="/exemption-requests/{request_id}/certificates" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListExemptionRequestCertificatesExemptionRequestsRequestIdCertificatesGetRequest.new(
  request_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.exemption_requests.list_exemption_request_certificates_exemption_requests_request_id_certificates_get(request: req, security: Models::Ops::ListExemptionRequestCertificatesExemptionRequestsRequestIdCertificatesGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                    | Type                                                                                                                                                                                                         | Required                                                                                                                                                                                                     | Description                                                                                                                                                                                                  |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                                                    | [Models::Ops::ListExemptionRequestCertificatesExemptionRequestsRequestIdCertificatesGetRequest](../../models/operations/listexemptionrequestcertificatesexemptionrequestsrequestidcertificatesgetrequest.md) | :heavy_check_mark:                                                                                                                                                                                           | The request object to use for the request.                                                                                                                                                                   |
| `security`                                                                                                                                                                                                   | [Models::Ops::ListExemptionRequestCertificatesExemptionRequestsRequestIdCertificatesGetSecurity](../../models/ops/listexemptionrequestcertificatesexemptionrequestsrequestidcertificatesget_e8ebb3.md)       | :heavy_check_mark:                                                                                                                                                                                           | The security requirements to use for the request.                                                                                                                                                            |

### Response

**[T.nilable(T::Array[Models::Tenanted::ExemptionRequestCertificate])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## resend_exemption_request_exemption_requests_request_id_resend_post

Mint a fresh upload link, extend it for another 60 days, email it to the customer, and return the updated request. Allowed once per request, and only while the request is partially completed; the status is unchanged. Send an optional `notesForCustomer` in the body to replace the note in the resend email (a `null` clears it); omit the body to reuse the request's stored note. Returns 409 if the request is ineligible or has already been resent, 403 `plan_upgrade_required` when the organization needs a paid plan, or 403 `forbidden` when its plan does not include exemption certificate management, and 503 if the email could not be sent (the request is left resendable).

### Example Usage

<!-- UsageSnippet language="ruby" operationID="resend_exemption_request_exemption_requests__request_id__resend_post" method="post" path="/exemption-requests/{request_id}/resend" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ResendExemptionRequestExemptionRequestsRequestIdResendPostRequest.new(
  request_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  exemption_request_resend: Models::Tenanted::ExemptionRequestResend.new(
    notes_for_customer: 'Reminder: please upload your resale certificate.'
  )
)
res = s.tenanted.exemption_requests.resend_exemption_request_exemption_requests_request_id_resend_post(request: req, security: Models::Ops::ResendExemptionRequestExemptionRequestsRequestIdResendPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                      | Type                                                                                                                                                                           | Required                                                                                                                                                                       | Description                                                                                                                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                      | [Models::Ops::ResendExemptionRequestExemptionRequestsRequestIdResendPostRequest](../../models/operations/resendexemptionrequestexemptionrequestsrequestidresendpostrequest.md) | :heavy_check_mark:                                                                                                                                                             | The request object to use for the request.                                                                                                                                     |
| `security`                                                                                                                                                                     | [Models::Ops::ResendExemptionRequestExemptionRequestsRequestIdResendPostSecurity](../../models/ops/resendexemptionrequestexemptionrequestsrequestidresendpostsecurity.md)      | :heavy_check_mark:                                                                                                                                                             | The security requirements to use for the request.                                                                                                                              |

### Response

**[T.nilable(Models::Tenanted::ExemptionRequest)](../../models/operations/exemptionrequest.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |