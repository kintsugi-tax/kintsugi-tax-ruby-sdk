# Tenanted.Registrations

## Overview

### Available Operations

* [get_registration_jurisdiction_fields_registration_jurisdiction_fields_get](#get_registration_jurisdiction_fields_registration_jurisdiction_fields_get) - Get a jurisdiction's registration form
* [list_registration_jurisdictions_registration_jurisdictions_get](#list_registration_jurisdictions_registration_jurisdictions_get) - List registration jurisdictions
* [list_registrations_registrations_get](#list_registrations_registrations_get) - List registrations
* [create_registration_registrations_post](#create_registration_registrations_post) - Create a registration
* [get_registration_registrations_registration_id_get](#get_registration_registrations_registration_id_get) - Get a registration by id
* [update_registration_registrations_registration_id_patch](#update_registration_registrations_registration_id_patch) - Update a registration
* [upload_registration_attachment_registrations_registration_id_attachments_post](#upload_registration_attachment_registrations_registration_id_attachments_post) - Upload an attachment for a registration
* [deregister_registration_registrations_registration_id_deregister_post](#deregister_registration_registrations_registration_id_deregister_post) - Deregister a registration
* [list_registration_oss_countries_registrations_registration_id_oss_countries_get](#list_registration_oss_countries_registrations_registration_id_oss_countries_get) - List a registration's OSS countries

## get_registration_jurisdiction_fields_registration_jurisdiction_fields_get

Return the fields a jurisdiction requires on a registration: a JSON Schema plus UI metadata for rendering the form. This is reference data shared by every organization, but a valid credential is still required. The schema's property names match the `jurisdictionSpecificFields` you send on a registration create. When the jurisdiction needs no jurisdiction-specific fields, `defaultForm` is `true`, the schema is an empty object and `metadata` is `null`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_registration_jurisdiction_fields_registration_jurisdiction_fields_get" method="get" path="/registration-jurisdiction-fields" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetRegistrationJurisdictionFieldsRegistrationJurisdictionFieldsGetRequest.new(
  country_code: 'US',
  state_code: 'AL',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.registrations.get_registration_jurisdiction_fields_registration_jurisdiction_fields_get(request: req, security: Models::Ops::GetRegistrationJurisdictionFieldsRegistrationJurisdictionFieldsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                      | Type                                                                                                                                                                                           | Required                                                                                                                                                                                       | Description                                                                                                                                                                                    |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                      | [Models::Ops::GetRegistrationJurisdictionFieldsRegistrationJurisdictionFieldsGetRequest](../../models/operations/getregistrationjurisdictionfieldsregistrationjurisdictionfieldsgetrequest.md) | :heavy_check_mark:                                                                                                                                                                             | The request object to use for the request.                                                                                                                                                     |
| `security`                                                                                                                                                                                     | [Models::Ops::GetRegistrationJurisdictionFieldsRegistrationJurisdictionFieldsGetSecurity](../../models/ops/getregistrationjurisdictionfieldsregistrationjurisdictionfieldsgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                                             | The security requirements to use for the request.                                                                                                                                              |

### Response

**[T.nilable(Models::Tenanted::JurisdictionFields)](../../models/operations/jurisdictionfields.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_registration_jurisdictions_registration_jurisdictions_get

List the country/state jurisdictions your organizations hold registrations in. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` header to narrow to one. The whole set is returned in one response. `status` takes a comma-separated list and keeps only jurisdictions with a registration in one of those statuses; omit it to include every status.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_registration_jurisdictions_registration_jurisdictions_get" method="get" path="/registration-jurisdictions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListRegistrationJurisdictionsRegistrationJurisdictionsGetRequest.new(
  status: 'REGISTERED,PROCESSING',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.registrations.list_registration_jurisdictions_registration_jurisdictions_get(request: req, security: Models::Ops::ListRegistrationJurisdictionsRegistrationJurisdictionsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                    | Type                                                                                                                                                                         | Required                                                                                                                                                                     | Description                                                                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                    | [Models::Ops::ListRegistrationJurisdictionsRegistrationJurisdictionsGetRequest](../../models/operations/listregistrationjurisdictionsregistrationjurisdictionsgetrequest.md) | :heavy_check_mark:                                                                                                                                                           | The request object to use for the request.                                                                                                                                   |
| `security`                                                                                                                                                                   | [Models::Ops::ListRegistrationJurisdictionsRegistrationJurisdictionsGetSecurity](../../models/ops/listregistrationjurisdictionsregistrationjurisdictionsgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                           | The security requirements to use for the request.                                                                                                                            |

### Response

**[T.nilable(Models::Tenanted::RegistrationJurisdictionList)](../../models/operations/registrationjurisdictionlist.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_registrations_registrations_get

List tax registrations, keyset-paginated. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Every filter takes a comma-separated list and matches any of the values you send. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor` or `previousCursor` to page; `hasMore` and `hasPrevious` report whether a page exists that way. Pass `sort` and `order` to order the list; omit `sort` to keep the default order. None of the sort keys is index-backed, so sorting a large organization's registrations sorts the whole matching set. A cursor is only valid for the sort, the filters AND the organization scope it was issued under, including any selector header: change any of them and start again from the first page.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_registrations_registrations_get" method="get" path="/registrations" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListRegistrationsRegistrationsGetRequest.new(
  status: 'REGISTERED,PROCESSING',
  country_code: 'US,CA',
  state_code: 'CA,NY',
  filing_frequency: 'MONTHLY,QUARTERLY',
  tax_type: 'SALES_TAX,SALES_AND_USE_TAX',
  managed_by: 'PARTNER',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.registrations.list_registrations_registrations_get(request: req, security: Models::Ops::ListRegistrationsRegistrationsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                    | Type                                                                                                                         | Required                                                                                                                     | Description                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                    | [Models::Ops::ListRegistrationsRegistrationsGetRequest](../../models/operations/listregistrationsregistrationsgetrequest.md) | :heavy_check_mark:                                                                                                           | The request object to use for the request.                                                                                   |
| `security`                                                                                                                   | [Models::Ops::ListRegistrationsRegistrationsGetSecurity](../../models/ops/listregistrationsregistrationsgetsecurity.md)      | :heavy_check_mark:                                                                                                           | The security requirements to use for the request.                                                                            |

### Response

**[T.nilable(Models::Tenanted::RegistrationPage)](../../models/operations/registrationpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## create_registration_registrations_post

Register in one jurisdiction or record a registration you already hold. Send an `Organization-Id`, `Connection-Id` or `Entity-Id` header to say which organization it belongs to

`registrationImportType` chooses the kind of registration. REGULAR is the default and is a direct registration identified by `countryCode` and `stateCode`. OSS is an EU One Stop Shop scheme, identified by its member state instead. SST is the single Streamlined Sales Tax registration an organization may hold, covering the member states at once

DIRECT_REQUEST asks Kintsugi to obtain a registration you do not yet hold, rather than recording one you already have. Kintsugi resolves the jurisdiction from `countryCode`, `stateCode`, `taxType` and `locality`, opens the registration in PROCESSING for its team to complete, and requires a paid plan that includes managed registrations. A free plan is refused with 403 PLAN_UPGRADE_REQUIRED. A paid plan that does not include managed registrations is refused with 403 FORBIDDEN. A direct request for a use tax jurisdiction by an organization without Use Tax is refused with 403 PLAN_UPGRADE_REQUIRED

Use `POST /registration-preflights` first to see whether an existing registration would cover it

A REGULAR or OSS create can carry the portal sign-in you already hold: `username`, `password`, `securityQuestions`, and on REGULAR a `pin`. A REGULAR create can also carry `accessCode`, `signOnId`, `thirdPartyPassword` or `cdtfaThirdPartyAccessSecurityCode` inside `jurisdictionSpecificFields`, kept only by jurisdictions that ask for them. They are write-only. Sending a value in any of these, or in `thirdPartyPassphrase`, needs the access that `PATCH /registrations/{registrationId}/credentials` needs, else 403 FORBIDDEN, even where the value is not kept. Alabama and Kansas require some of these in `jurisdictionSpecificFields`, so sending that object for either always needs this access. A `null`, or an empty `securityQuestions` list, stores nothing and needs no extra access

An SST registration is write-only on this surface. It records the organization's Streamlined Sales Tax enrollment and sign-in, and unlike a REGULAR or OSS registration it is not returned by `GET /registrations/{registrationId}` or the list

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_registration_registrations_post" method="post" path="/registrations" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateRegistrationRegistrationsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  request_body: Models::Tenanted::SstRegistrationCreate.new(
    registration_import_type: 'SST',
    username: 'Lloyd.Oberbrunner',
    password: 'oh7Iz3pasYnmlYe'
  )
)
res = s.tenanted.registrations.create_registration_registrations_post(request: req, security: Models::Ops::CreateRegistrationRegistrationsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::CreateRegistrationRegistrationsPostRequest](../../models/operations/createregistrationregistrationspostrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |
| `security`                                                                                                                       | [Models::Ops::CreateRegistrationRegistrationsPostSecurity](../../models/ops/createregistrationregistrationspostsecurity.md)      | :heavy_check_mark:                                                                                                               | The security requirements to use for the request.                                                                                |

### Response

**[T.nilable(Models::Ops::CreateRegistrationRegistrationsPostResponse)](../../models/operations/createregistrationregistrationspostresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_registration_registrations_registration_id_get

Fetch a single tax registration by id. Searched across every organization your credential owns, so no selector is needed for a known id. Returns 404 if the registration does not exist or belongs to an organization your credential cannot access, so the API never confirms an id exists.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_registration_registrations__registration_id__get" method="get" path="/registrations/{registration_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetRegistrationRegistrationsRegistrationIdGetRequest.new(
  registration_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.registrations.get_registration_registrations_registration_id_get(request: req, security: Models::Ops::GetRegistrationRegistrationsRegistrationIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                            | Type                                                                                                                                                 | Required                                                                                                                                             | Description                                                                                                                                          |
| ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                            | [Models::Ops::GetRegistrationRegistrationsRegistrationIdGetRequest](../../models/operations/getregistrationregistrationsregistrationidgetrequest.md) | :heavy_check_mark:                                                                                                                                   | The request object to use for the request.                                                                                                           |
| `security`                                                                                                                                           | [Models::Ops::GetRegistrationRegistrationsRegistrationIdGetSecurity](../../models/ops/getregistrationregistrationsregistrationidgetsecurity.md)      | :heavy_check_mark:                                                                                                                                   | The security requirements to use for the request.                                                                                                    |

### Response

**[T.nilable(Models::Tenanted::Registration)](../../models/operations/registration.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_registration_registrations_registration_id_patch

Update a registration. This is a partial update: a property you leave out is unchanged, and a date, timestamp or free-text property you send as `null` is cleared. `null` on `filingFrequency`, a boolean or another enum returns 422.

Where Kintsugi derives the first filing period, `createFilingsFrom` is recalculated when `filingFrequency` or `registrationDate` changes. Sending `createFilingsFrom` without changing either returns 400. Changing `registrationDate` to a date after the registration's saved deregistration closure date also returns 400.

Returns 404 if the registration does not exist or belongs to an organization your credential cannot access, so the API never confirms an id exists. The jurisdiction, the lifecycle status and the sign-in credentials are not editable here: a registration cannot be moved to another jurisdiction, and the other two are separate operations.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_registration_registrations__registration_id__patch" method="patch" path="/registrations/{registration_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdateRegistrationRegistrationsRegistrationIdPatchRequest.new(
  registration_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  registration_update: Models::Tenanted::RegistrationUpdate.new(
    registration_date: Date.parse('2026-01-01'),
    registration_email: 'tax@example.com',
    create_filings_from: Date.parse('2026-01-01')
  )
)
res = s.tenanted.registrations.update_registration_registrations_registration_id_patch(request: req, security: Models::Ops::UpdateRegistrationRegistrationsRegistrationIdPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                      | Type                                                                                                                                                           | Required                                                                                                                                                       | Description                                                                                                                                                    |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                      | [Models::Ops::UpdateRegistrationRegistrationsRegistrationIdPatchRequest](../../models/operations/updateregistrationregistrationsregistrationidpatchrequest.md) | :heavy_check_mark:                                                                                                                                             | The request object to use for the request.                                                                                                                     |
| `security`                                                                                                                                                     | [Models::Ops::UpdateRegistrationRegistrationsRegistrationIdPatchSecurity](../../models/ops/updateregistrationregistrationsregistrationidpatchsecurity.md)      | :heavy_check_mark:                                                                                                                                             | The security requirements to use for the request.                                                                                                              |

### Response

**[T.nilable(Models::Tenanted::Registration)](../../models/operations/registration.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## upload_registration_attachment_registrations_registration_id_attachments_post

Attach a file to a registration in the resolved organization, as `multipart/form-data` with the file in the `file` part. Any file type is accepted, up to 10 MB. Returns the stored attachment's metadata. Returns 404 if the registration does not exist or belongs to an organization your credential cannot access, and 413 if the file exceeds the size limit.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="upload_registration_attachment_registrations__registration_id__attachments_post" method="post" path="/registrations/{registration_id}/attachments" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UploadRegistrationAttachmentRegistrationsRegistrationIdAttachmentsPostRequest.new(
  registration_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  body_upload_registration_attachment_registrations_registration_id_attachments_post: Models::Tenanted::BodyUploadRegistrationAttachmentRegistrationsRegistrationIdAttachmentsPost.new(
    file: Models::Tenanted::BodyUploadRegistrationAttachmentRegistrationsRegistrationIdAttachmentsPostFile.new(
      file_name: 'example.file',
      content: File.binread('example.file')
    )
  )
)
res = s.tenanted.registrations.upload_registration_attachment_registrations_registration_id_attachments_post(request: req, security: Models::Ops::UploadRegistrationAttachmentRegistrationsRegistrationIdAttachmentsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                              | Type                                                                                                                                                                                                   | Required                                                                                                                                                                                               | Description                                                                                                                                                                                            |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                                              | [Models::Ops::UploadRegistrationAttachmentRegistrationsRegistrationIdAttachmentsPostRequest](../../models/operations/uploadregistrationattachmentregistrationsregistrationidattachmentspostrequest.md) | :heavy_check_mark:                                                                                                                                                                                     | The request object to use for the request.                                                                                                                                                             |
| `security`                                                                                                                                                                                             | [Models::Ops::UploadRegistrationAttachmentRegistrationsRegistrationIdAttachmentsPostSecurity](../../models/ops/uploadregistrationattachmentregistrationsregistrationidattachmentspostsecurity.md)      | :heavy_check_mark:                                                                                                                                                                                     | The security requirements to use for the request.                                                                                                                                                      |

### Response

**[T.nilable(Models::Tenanted::RegistrationAttachment)](../../models/operations/registrationattachment.md)**

### Errors

| Error Type                        | Status Code                       | Content Type                      |
| --------------------------------- | --------------------------------- | --------------------------------- |
| Models::Tenanted::ErrorEnvelope   | 400, 401, 403, 404, 409, 413, 422 | application/json                  |
| Errors::APIError                  | 4XX, 5XX                          | \*/\*                             |

## deregister_registration_registrations_registration_id_deregister_post

Begin deregistering a registration, moving it into the DEREGISTERING lifecycle status. Send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to say which organization it belongs to. The body must include `closureDate`, `reason`, and `finalReturnAcknowledged`. It may also include `requestId`, a client-minted id for this confirm attempt stored on the audit row.

Returns 404 if the registration does not exist or belongs to an organization your credential cannot access, so the API never confirms an id exists. Returns 403 with code `partner_billing_setup_required` when a live partner-billed client still needs portfolio billing setup. Returns 409 if the registration is in a lifecycle status it cannot be deregistered from. Returns 400 if `closureDate` is before the registration date.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="deregister_registration_registrations__registration_id__deregister_post" method="post" path="/registrations/{registration_id}/deregister" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::DeregisterRegistrationRegistrationsRegistrationIdDeregisterPostRequest.new(
  registration_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  deregister_registration_request: Models::Tenanted::DeregisterRegistrationRequest.new(
    closure_date: Date.parse('2026-02-15'),
    public_deregistration_reason_enum: Models::Tenanted::PublicDeregistrationReasonEnum::CLOSING_NEXUS_IN_STATE,
    final_return_acknowledged: true
  )
)
res = s.tenanted.registrations.deregister_registration_registrations_registration_id_deregister_post(request: req, security: Models::Ops::DeregisterRegistrationRegistrationsRegistrationIdDeregisterPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                | Type                                                                                                                                                                                     | Required                                                                                                                                                                                 | Description                                                                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                | [Models::Ops::DeregisterRegistrationRegistrationsRegistrationIdDeregisterPostRequest](../../models/operations/deregisterregistrationregistrationsregistrationidderegisterpostrequest.md) | :heavy_check_mark:                                                                                                                                                                       | The request object to use for the request.                                                                                                                                               |
| `security`                                                                                                                                                                               | [Models::Ops::DeregisterRegistrationRegistrationsRegistrationIdDeregisterPostSecurity](../../models/ops/deregisterregistrationregistrationsregistrationidderegisterpostsecurity.md)      | :heavy_check_mark:                                                                                                                                                                       | The security requirements to use for the request.                                                                                                                                        |

### Response

**[T.nilable(Models::Tenanted::Registration)](../../models/operations/registration.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_registration_oss_countries_registrations_registration_id_oss_countries_get

List the EU member states an EU One Stop Shop registration covers. Searched across every organization your credential owns, so no selector is needed for a known id. Returns 404 if the registration does not exist or belongs to an organization your credential cannot access, so the API never confirms an id exists. A registration that is not an EU OSS scheme returns an empty list.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_registration_oss_countries_registrations__registration_id__oss_countries_get" method="get" path="/registrations/{registration_id}/oss-countries" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListRegistrationOssCountriesRegistrationsRegistrationIdOssCountriesGetRequest.new(
  registration_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.registrations.list_registration_oss_countries_registrations_registration_id_oss_countries_get(request: req, security: Models::Ops::ListRegistrationOssCountriesRegistrationsRegistrationIdOssCountriesGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                              | Type                                                                                                                                                                                                   | Required                                                                                                                                                                                               | Description                                                                                                                                                                                            |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                                              | [Models::Ops::ListRegistrationOssCountriesRegistrationsRegistrationIdOssCountriesGetRequest](../../models/operations/listregistrationosscountriesregistrationsregistrationidosscountriesgetrequest.md) | :heavy_check_mark:                                                                                                                                                                                     | The request object to use for the request.                                                                                                                                                             |
| `security`                                                                                                                                                                                             | [Models::Ops::ListRegistrationOssCountriesRegistrationsRegistrationIdOssCountriesGetSecurity](../../models/ops/listregistrationosscountriesregistrationsregistrationidosscountriesgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                                                     | The security requirements to use for the request.                                                                                                                                                      |

### Response

**[T.nilable(Models::Tenanted::RegistrationOssCountryList)](../../models/operations/registrationosscountrylist.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |