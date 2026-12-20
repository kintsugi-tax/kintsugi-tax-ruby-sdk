# Tenanted.Organizations

## Overview

### Available Operations

* [get_organization_details](#get_organization_details) - Get organization details
* [patch_organization_details](#patch_organization_details) - Update organization details
* [list_organizations](#list_organizations) - List organizations

## get_organization_details

Returns the organization details for the org selected by Organization-Id, Connection-Id, or Entity-Id. Owners and contact SSN/DL are not included.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_organization_details" method="get" path="/organization-details" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetOrganizationDetailsRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.organizations.get_organization_details(request: req, security: Models::Ops::GetOrganizationDetailsSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                              | Type                                                                                                   | Required                                                                                               | Description                                                                                            |
| ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| `request`                                                                                              | [Models::Ops::GetOrganizationDetailsRequest](../../models/operations/getorganizationdetailsrequest.md) | :heavy_check_mark:                                                                                     | The request object to use for the request.                                                             |
| `security`                                                                                             | [Models::Ops::GetOrganizationDetailsSecurity](../../models/ops/getorganizationdetailssecurity.md)      | :heavy_check_mark:                                                                                     | The security requirements to use for the request.                                                      |

### Response

**[T.nilable(Models::Tenanted::OrganizationProfile)](../../models/operations/organizationprofile.md)**

### Errors

| Error Type                            | Status Code                           | Content Type                          |
| ------------------------------------- | ------------------------------------- | ------------------------------------- |
| Models::Tenanted::ErrorEnvelope       | 400, 401, 404                         | application/json                      |
| Models::Tenanted::HTTPValidationError | 422                                   | application/json                      |
| Errors::APIError                      | 4XX, 5XX                              | \*/\*                                 |

## patch_organization_details

Partial update of business details, addresses, and contact. Send only the fields you want to change: an omitted section or field is left unchanged, and a sent field is written exactly as sent. Send null to clear a field whose description says it accepts null; null on any other field returns 422. Send null for `taxId` to remove the tax id. `taxId` needs an incorporation country, sent or stored, or the request returns 400. A US `ein` that fails the format or all-zero check returns 400. Creates the details row on the first write. Contact SSN/DL and auto-file flags are not accepted.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="patch_organization_details" method="patch" path="/organization-details" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::PatchOrganizationDetailsRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  organization_details_patch: Models::Tenanted::OrganizationDetailsPatch.new(
    business_details: Models::Tenanted::BusinessDetailsUpdate.new(
      business_name: 'Acme Inc',
      public_entity_type_enum: Models::Tenanted::PublicEntityTypeEnum::LLC,
      dba: 'Acme',
      incorporation_state: 'DE',
      incorporation_country_code: 'US',
      ein: '12-3456789',
      business_description: 'Sells software',
      first_operations_date: Date.parse('2020-01-15'),
      tax_id: '12-3456789',
      home_state_registration: 'HS-001',
      naics: '541511',
      business_phone: '+1-415-555-0100',
      business_email: 'ops@acme.example',
      business_fiscal_year_end: Date.parse('2026-12-31'),
      public_accounting_model_enum: Models::Tenanted::PublicAccountingModelEnum::ACCRUAL,
      business_websites: [
        'acme.com',
        'https://shop.acme.com',
      ]
    ),
    addresses: Models::Tenanted::AddressesUpdate.new(
      company: Models::Tenanted::CompanyAddressUpdate.new(
        address1: '123 Main St',
        address2: 'Suite 100',
        city: 'San Francisco',
        state: 'CA',
        postal_code: '94105',
        country_code: 'US',
        city_is_unincorporated: false
      ),
      business: Models::Tenanted::AddressUpdate.new(
        address1: '123 Main St',
        address2: 'Suite 100',
        city: 'San Francisco',
        state: 'CA',
        postal_code: '94105',
        country_code: 'US'
      ),
      mailing: Models::Tenanted::AddressUpdate.new(
        address1: '123 Main St',
        address2: 'Suite 100',
        city: 'San Francisco',
        state: 'CA',
        postal_code: '94105',
        country_code: 'US'
      )
    ),
    contact: Models::Tenanted::ContactUpdate.new(
      name: 'Jane Doe',
      phone: '+1-415-555-0101',
      email: 'jane@acme.example',
      dob: Date.parse('1985-04-12'),
      title: 'CEO',
      address1: '456 Oak Ave',
      city: 'Oakland',
      state: 'CA',
      postal_code: '94607',
      country_code: 'US'
    )
  )
)
res = s.tenanted.organizations.patch_organization_details(request: req, security: Models::Ops::PatchOrganizationDetailsSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                  | Type                                                                                                       | Required                                                                                                   | Description                                                                                                |
| ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                  | [Models::Ops::PatchOrganizationDetailsRequest](../../models/operations/patchorganizationdetailsrequest.md) | :heavy_check_mark:                                                                                         | The request object to use for the request.                                                                 |
| `security`                                                                                                 | [Models::Ops::PatchOrganizationDetailsSecurity](../../models/ops/patchorganizationdetailssecurity.md)      | :heavy_check_mark:                                                                                         | The security requirements to use for the request.                                                          |

### Response

**[T.nilable(Models::Tenanted::OrganizationProfile)](../../models/operations/organizationprofile.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 404, 422              | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_organizations

List the organizations your credential can access, keyset-paginated and ordered by name. A portfolio credential lists every organization it owns; narrow to one with an `Organization-Id` selector. A user session can pass `membersOnly` to list the organizations it belongs to directly (`true`) or those plus its portfolio organizations (`false`), and `selectedOrganizationId` to show one organization first. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor` to page forward; `hasMore` is false on the last page. Optionally filter by `search` (name substring) and `status`. Each row is lean by default; pass `expand=details` to embed the directory-detail fields (entity type, masked EIN, industry, primary contact, registered-state count, portfolio join date) under `details` in the same call. Pass `expand=filingMetrics` to embed each organization's filing rollup (total, filed, pending approval, overdue and total liability) under `filingMetrics`. Repeat `expand` to embed both.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_organizations" method="get" path="/organizations" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListOrganizationsRequest.new(
  selected_organization_id: 'orgn_12345',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.organizations.list_organizations(request: req, security: Models::Ops::ListOrganizationsSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                    | Type                                                                                         | Required                                                                                     | Description                                                                                  |
| -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `request`                                                                                    | [Models::Ops::ListOrganizationsRequest](../../models/operations/listorganizationsrequest.md) | :heavy_check_mark:                                                                           | The request object to use for the request.                                                   |
| `security`                                                                                   | [Models::Ops::ListOrganizationsSecurity](../../models/ops/listorganizationssecurity.md)      | :heavy_check_mark:                                                                           | The security requirements to use for the request.                                            |

### Response

**[T.nilable(Models::Tenanted::OrganizationPage)](../../models/operations/organizationpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |