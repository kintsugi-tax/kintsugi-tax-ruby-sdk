# Tenanted.Exemptions

## Overview

### Available Operations

* [create_exemption_exemptions_post](#create_exemption_exemptions_post) - Create an exemption
* [list_exemptions_exemptions_get](#list_exemptions_exemptions_get) - List exemptions
* [get_exemption_exemptions_exemption_id_get](#get_exemption_exemptions_exemption_id_get) - Get an exemption by id
* [update_exemption_exemptions_exemption_id_patch](#update_exemption_exemptions_exemption_id_patch) - Update an exemption
* [archive_exemption_exemptions_exemption_id_delete](#archive_exemption_exemptions_exemption_id_delete) - Archive an exemption
* [upload_exemption_certificate_exemptions_exemption_id_certificates_post](#upload_exemption_certificate_exemptions_exemption_id_certificates_post) - Upload an exemption certificate
* [download_exemption_certificate_exemptions_exemption_id_certificates_certificate_id_get](#download_exemption_certificate_exemptions_exemption_id_certificates_certificate_id_get) - Download an exemption certificate

## create_exemption_exemptions_post

Create an exemption in the resolved organization. `customerId` is required and must belong to that organization; so must `transactionId` when you send one. `source` is not accepted on the body: an exemption created through this API is always recorded with source API. ARCHIVED is not an accepted `status` here; an archived exemption is absent from every read on this API.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_exemption_exemptions_post" method="post" path="/exemptions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateExemptionExemptionsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  exemption_create: Models::Tenanted::ExemptionCreate.new(
    public_exemption_type_enum: Models::Tenanted::PublicExemptionTypeEnum::CUSTOMER,
    jurisdiction_use_percent: '25.00',
    start_date: Date.parse('2026-01-01'),
    end_date: Date.parse('2026-12-31'),
    country_code: 'US',
    jurisdiction: 'CA',
    fein: '12-3456789',
    sales_tax_id: 'ST-98765',
    customer_id: 'cust_2mNpQr7Ls8f3k'
  )
)
res = s.tenanted.exemptions.create_exemption_exemptions_post(request: req, security: Models::Ops::CreateExemptionExemptionsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                            | Type                                                                                                                 | Required                                                                                                             | Description                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                            | [Models::Ops::CreateExemptionExemptionsPostRequest](../../models/operations/createexemptionexemptionspostrequest.md) | :heavy_check_mark:                                                                                                   | The request object to use for the request.                                                                           |
| `security`                                                                                                           | [Models::Ops::CreateExemptionExemptionsPostSecurity](../../models/ops/createexemptionexemptionspostsecurity.md)      | :heavy_check_mark:                                                                                                   | The security requirements to use for the request.                                                                    |

### Response

**[T.nilable(Models::Tenanted::Exemption)](../../models/operations/exemption.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_exemptions_exemptions_get

List exemptions, keyset-paginated. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Filter to one customer's exemptions with `customerId`, and to a country, jurisdiction, validity start or end date, connection, or a customer name / email substring with the matching parameter. Pass `sort` and `order` to order the list; omit `sort` to keep the default order. `sort=customerName` orders by the owning customer's name. Pass `expand=customer` to embed the owning customer's `companyName` and `customerName` under `customer` on each row. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor` or `previousCursor` to page; `hasMore` and `hasPrevious` report whether a page exists that way. Archived exemptions are excluded. A cursor is only valid for the sort, the filters AND the organization scope it was issued under, including any selector header: change any of them and start again from the first page. `expand` does not affect which exemptions are returned, so a cursor stays valid whether or not you pass it.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_exemptions_exemptions_get" method="get" path="/exemptions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListExemptionsExemptionsGetRequest.new(
  status: 'ACTIVE,EXPIRED',
  exemption_type: 'customer,wholesale',
  country: 'US,CA',
  jurisdiction: 'CA',
  start_date: Date.parse('2026-01-01'),
  end_date: Date.parse('2026-12-31'),
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.exemptions.list_exemptions_exemptions_get(request: req, security: Models::Ops::ListExemptionsExemptionsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                        | [Models::Ops::ListExemptionsExemptionsGetRequest](../../models/operations/listexemptionsexemptionsgetrequest.md) | :heavy_check_mark:                                                                                               | The request object to use for the request.                                                                       |
| `security`                                                                                                       | [Models::Ops::ListExemptionsExemptionsGetSecurity](../../models/ops/listexemptionsexemptionsgetsecurity.md)      | :heavy_check_mark:                                                                                               | The security requirements to use for the request.                                                                |

### Response

**[T.nilable(Models::Tenanted::ExemptionPage)](../../models/operations/exemptionpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_exemption_exemptions_exemption_id_get

Fetch a single exemption by id. Searched across every organization your credential owns, so no selector is needed for a known id. Pass `expand=customer` to embed the owning customer's `companyName` and `customerName` under `customer`. Returns 404 if the exemption does not exist, is archived, or belongs to an organization your credential cannot access, so the API never confirms an id exists.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_exemption_exemptions__exemption_id__get" method="get" path="/exemptions/{exemption_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetExemptionExemptionsExemptionIdGetRequest.new(
  exemption_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.exemptions.get_exemption_exemptions_exemption_id_get(request: req, security: Models::Ops::GetExemptionExemptionsExemptionIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                          | Type                                                                                                                               | Required                                                                                                                           | Description                                                                                                                        |
| ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                          | [Models::Ops::GetExemptionExemptionsExemptionIdGetRequest](../../models/operations/getexemptionexemptionsexemptionidgetrequest.md) | :heavy_check_mark:                                                                                                                 | The request object to use for the request.                                                                                         |
| `security`                                                                                                                         | [Models::Ops::GetExemptionExemptionsExemptionIdGetSecurity](../../models/ops/getexemptionexemptionsexemptionidgetsecurity.md)      | :heavy_check_mark:                                                                                                                 | The security requirements to use for the request.                                                                                  |

### Response

**[T.nilable(Models::Tenanted::Exemption)](../../models/operations/exemption.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_exemption_exemptions_exemption_id_patch

Update an exemption in the resolved organization. Only the fields you send are applied, except `status` and `endDate`, which can also follow from other changes (see each field); send `endDate`, `fein` or `salesTaxId` as `null` to clear it. A Regular long-term MPU exemption cannot clear `endDate`. `customerId`, `exemptionType`, `countryCode` and `jurisdiction` cannot be changed, since they define which exemption this is: create a new exemption instead. Sending `reseller` as `true` on an ACTIVE exemption marks its customer a reseller, which can change the `exemptionType` of this and the customer's other active exemptions to `wholesale`. An exemption that is or becomes ACTIVE has the transactions it covers requeued for tax recalculation, which happens after this call returns.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_exemption_exemptions__exemption_id__patch" method="patch" path="/exemptions/{exemption_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdateExemptionExemptionsExemptionIdPatchRequest.new(
  exemption_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  exemption_update: Models::Tenanted::ExemptionUpdate.new(
    start_date: Date.parse('2026-01-01'),
    end_date: Date.parse('2026-12-31'),
    fein: '12-3456789',
    sales_tax_id: 'ST-98765'
  )
)
res = s.tenanted.exemptions.update_exemption_exemptions_exemption_id_patch(request: req, security: Models::Ops::UpdateExemptionExemptionsExemptionIdPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                    | Type                                                                                                                                         | Required                                                                                                                                     | Description                                                                                                                                  |
| -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                    | [Models::Ops::UpdateExemptionExemptionsExemptionIdPatchRequest](../../models/operations/updateexemptionexemptionsexemptionidpatchrequest.md) | :heavy_check_mark:                                                                                                                           | The request object to use for the request.                                                                                                   |
| `security`                                                                                                                                   | [Models::Ops::UpdateExemptionExemptionsExemptionIdPatchSecurity](../../models/ops/updateexemptionexemptionsexemptionidpatchsecurity.md)      | :heavy_check_mark:                                                                                                                           | The security requirements to use for the request.                                                                                            |

### Response

**[T.nilable(Models::Tenanted::Exemption)](../../models/operations/exemption.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## archive_exemption_exemptions_exemption_id_delete

Archive an exemption in the resolved organization. Archiving is a soft delete: the exemption is retained but removed from this API, so afterwards it is absent from `GET /exemptions` and returns 404 from every read and write, and it stops being applied by tax calculation. Returns 404 if the exemption does not exist, is already archived, or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="archive_exemption_exemptions__exemption_id__delete" method="delete" path="/exemptions/{exemption_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ArchiveExemptionExemptionsExemptionIdDeleteRequest.new(
  exemption_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.exemptions.archive_exemption_exemptions_exemption_id_delete(request: req, security: Models::Ops::ArchiveExemptionExemptionsExemptionIdDeleteSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))


```

### Parameters

| Parameter                                                                                                                                        | Type                                                                                                                                             | Required                                                                                                                                         | Description                                                                                                                                      |
| ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                        | [Models::Ops::ArchiveExemptionExemptionsExemptionIdDeleteRequest](../../models/operations/archiveexemptionexemptionsexemptioniddeleterequest.md) | :heavy_check_mark:                                                                                                                               | The request object to use for the request.                                                                                                       |
| `security`                                                                                                                                       | [Models::Ops::ArchiveExemptionExemptionsExemptionIdDeleteSecurity](../../models/ops/archiveexemptionexemptionsexemptioniddeletesecurity.md)      | :heavy_check_mark:                                                                                                                               | The security requirements to use for the request.                                                                                                |

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## upload_exemption_certificate_exemptions_exemption_id_certificates_post

Attach a certificate document to an exemption in the resolved organization, as `multipart/form-data` with the file in the `file` part. The file must be a PDF and at most 10 MB. Returns the stored certificate's metadata; fetch its bytes with `GET /exemptions/{exemptionId}/certificates/{certificateId}`. Returns 404 if the exemption does not exist, is archived, or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="upload_exemption_certificate_exemptions__exemption_id__certificates_post" method="post" path="/exemptions/{exemption_id}/certificates" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UploadExemptionCertificateExemptionsExemptionIdCertificatesPostRequest.new(
  exemption_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  body_upload_exemption_certificate_exemptions_exemption_id_certificates_post: Models::Tenanted::BodyUploadExemptionCertificateExemptionsExemptionIdCertificatesPost.new(
    file: Models::Tenanted::File.new(
      file_name: 'example.file',
      content: File.binread('example.file')
    )
  )
)
res = s.tenanted.exemptions.upload_exemption_certificate_exemptions_exemption_id_certificates_post(request: req, security: Models::Ops::UploadExemptionCertificateExemptionsExemptionIdCertificatesPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                | Type                                                                                                                                                                                     | Required                                                                                                                                                                                 | Description                                                                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                | [Models::Ops::UploadExemptionCertificateExemptionsExemptionIdCertificatesPostRequest](../../models/operations/uploadexemptioncertificateexemptionsexemptionidcertificatespostrequest.md) | :heavy_check_mark:                                                                                                                                                                       | The request object to use for the request.                                                                                                                                               |
| `security`                                                                                                                                                                               | [Models::Ops::UploadExemptionCertificateExemptionsExemptionIdCertificatesPostSecurity](../../models/ops/uploadexemptioncertificateexemptionsexemptionidcertificatespostsecurity.md)      | :heavy_check_mark:                                                                                                                                                                       | The security requirements to use for the request.                                                                                                                                        |

### Response

**[T.nilable(Models::Tenanted::ExemptionCertificate)](../../models/operations/exemptioncertificate.md)**

### Errors

| Error Type                        | Status Code                       | Content Type                      |
| --------------------------------- | --------------------------------- | --------------------------------- |
| Models::Tenanted::ErrorEnvelope   | 400, 401, 403, 404, 409, 413, 422 | application/json                  |
| Errors::APIError                  | 4XX, 5XX                          | \*/\*                             |

## download_exemption_certificate_exemptions_exemption_id_certificates_certificate_id_get

Return a certificate's metadata and a short-lived URL to download its bytes. Searched across every organization your credential owns, so no selector is needed for a known id. Fetch `downloadUrl` directly with a GET; it expires after `expiresInSeconds`. Returns 404 if the exemption or the certificate does not exist, is archived, or belongs to an organization your credential cannot access, or if the certificate is not attached to this exemption.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="download_exemption_certificate_exemptions__exemption_id__certificates__certificate_id__get" method="get" path="/exemptions/{exemption_id}/certificates/{certificate_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::DownloadExemptionCertificateExemptionsExemptionIdCertificatesCertificateIdGetRequest.new(
  exemption_id: '<id>',
  certificate_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.exemptions.download_exemption_certificate_exemptions_exemption_id_certificates_certificate_id_get(request: req, security: Models::Ops::DownloadExemptionCertificateExemptionsExemptionIdCertificatesCertificateIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                        | Type                                                                                                                                                                                                             | Required                                                                                                                                                                                                         | Description                                                                                                                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                                        | [Models::Ops::DownloadExemptionCertificateExemptionsExemptionIdCertificatesCertificateIdGetRequest](../../models/operations/downloadexemptioncertificateexemptionsexemptionidcertificatescertificatei_1a24ad.md) | :heavy_check_mark:                                                                                                                                                                                               | The request object to use for the request.                                                                                                                                                                       |
| `security`                                                                                                                                                                                                       | [Models::Ops::DownloadExemptionCertificateExemptionsExemptionIdCertificatesCertificateIdGetSecurity](../../models/ops/downloadexemptioncertificateexemptionsexemptionidcertificatescertificatei_2a5af3.md)       | :heavy_check_mark:                                                                                                                                                                                               | The security requirements to use for the request.                                                                                                                                                                |

### Response

**[T.nilable(Models::Tenanted::ExemptionCertificateDownload)](../../models/operations/exemptioncertificatedownload.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |