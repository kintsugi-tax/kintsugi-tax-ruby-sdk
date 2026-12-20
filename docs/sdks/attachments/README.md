# Tenanted.Attachments

## Overview

### Available Operations

* [list_attachments_attachments_get](#list_attachments_attachments_get) - List attachments for a related entity

## list_attachments_attachments_get

List the attachments held against one related entity, most recent first. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. `relatedEntityId` and `relatedEntityType` are both required; the type is `EXEMPTION`, `FILING`, `FILING_DOCUMENT` or `REGISTRATION`. A `REGISTRATION` listing returns every attachment stored on that registration that your organizations own, whoever uploaded it. Returns an empty list when the entity has no attachments, or is not one your credential can access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_attachments_attachments_get" method="get" path="/attachments" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListAttachmentsAttachmentsGetRequest.new(
  related_entity_id: 'exmp_2mNpQr7Ls8f3k',
  related_entity_type: 'EXEMPTION',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.attachments.list_attachments_attachments_get(request: req, security: Models::Ops::ListAttachmentsAttachmentsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                            | Type                                                                                                                 | Required                                                                                                             | Description                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                            | [Models::Ops::ListAttachmentsAttachmentsGetRequest](../../models/operations/listattachmentsattachmentsgetrequest.md) | :heavy_check_mark:                                                                                                   | The request object to use for the request.                                                                           |
| `security`                                                                                                           | [Models::Ops::ListAttachmentsAttachmentsGetSecurity](../../models/ops/listattachmentsattachmentsgetsecurity.md)      | :heavy_check_mark:                                                                                                   | The security requirements to use for the request.                                                                    |

### Response

**[T.nilable(T::Array[Models::Tenanted::Attachment])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |