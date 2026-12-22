# Tenanted.Customers

## Overview

### Available Operations

* [create_customer_customers_post](#create_customer_customers_post) - Create a customer
* [list_customers_customers_get](#list_customers_customers_get) - List customers
* [get_customer_customers_customer_id_get](#get_customer_customers_customer_id_get) - Get a customer by id
* [update_customer_customers_customer_id_patch](#update_customer_customers_customer_id_patch) - Update a customer
* [archive_customer_customers_customer_id_delete](#archive_customer_customers_customer_id_delete) - Archive a customer
* [upsert_customer_tax_registration_customers_customer_id_tax_registrations_post](#upsert_customer_tax_registration_customers_customer_id_tax_registrations_post) - Upsert a customer tax registration by tax id

## create_customer_customers_post

Create a customer in the resolved organization. Idempotent on `externalId` and `source`, and additionally on `connectionId` when you send one: sending the same values again returns the existing customer unchanged and responds `200` instead of creating a duplicate. The customer is not updated by this call; use `PATCH /customers/{customerId}` to update. Omitting `connectionId` matches an existing customer with that `externalId` and `source` whatever its connection. If the match is a customer you previously deleted, it is restored (not duplicated) so its transactions and exemptions stay attached to it. A new customer is always `ACTIVE`; delete one with `DELETE`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_customer_customers_post" method="post" path="/customers" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateCustomerCustomersPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  customer_create: Models::Tenanted::CustomerCreate.new(
    external_id: 'cust-1001',
    name: 'Acme Corp',
    source: Models::Tenanted::CustomerCreateSource::API,
    tax_registrations: [
      Models::Tenanted::CustomerTaxRegistrationWrite.new(
        country_code: 'CA',
        public_customer_tax_type_enum: Models::Tenanted::PublicCustomerTaxTypeEnum::UNKNOWN,
        tax_id: '123456789RT0001'
      ),
    ],
    state: 'CA',
    postal_code: '94105',
    country_code: 'US'
  )
)
res = s.tenanted.customers.create_customer_customers_post(request: req, security: Models::Ops::CreateCustomerCustomersPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                        | [Models::Ops::CreateCustomerCustomersPostRequest](../../models/operations/createcustomercustomerspostrequest.md) | :heavy_check_mark:                                                                                               | The request object to use for the request.                                                                       |
| `security`                                                                                                       | [Models::Ops::CreateCustomerCustomersPostSecurity](../../models/ops/createcustomercustomerspostsecurity.md)      | :heavy_check_mark:                                                                                               | The security requirements to use for the request.                                                                |

### Response

**[T.nilable(Models::Tenanted::Customer)](../../models/operations/customer.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_customers_customers_get

List customers, keyset-paginated. Covers every organization your credential can access; pass an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor` or `previousCursor` to page; Archived customers are excluded. `hasMore` and `hasPrevious` report whether a page exists that way. A cursor is only valid for the sort, the filters AND the organization scope it was issued under, including any selector header: change any of them and start again from the first page.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_customers_customers_get" method="get" path="/customers" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListCustomersCustomersGetRequest.new(
  country: 'US,CA',
  state: 'CA,NY',
  source: 'SHOPIFY,API',
  tax_id_validation_status: 'invalid,unable_to_check',
  api_version: Date.parse('2026-12-12'),
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.customers.list_customers_customers_get(request: req, security: Models::Ops::ListCustomersCustomersGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                    | Type                                                                                                         | Required                                                                                                     | Description                                                                                                  |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                    | [Models::Ops::ListCustomersCustomersGetRequest](../../models/operations/listcustomerscustomersgetrequest.md) | :heavy_check_mark:                                                                                           | The request object to use for the request.                                                                   |
| `security`                                                                                                   | [Models::Ops::ListCustomersCustomersGetSecurity](../../models/ops/listcustomerscustomersgetsecurity.md)      | :heavy_check_mark:                                                                                           | The security requirements to use for the request.                                                            |

### Response

**[T.nilable(Models::Tenanted::CustomerPage)](../../models/operations/customerpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_customer_customers_customer_id_get

Fetch a single customer by id. Returns 404 if the customer does not exist, is archived, or belongs to an organization your credential cannot access. A customer you cannot access and one that does not exist return the same 404, so the API never confirms an id exists.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_customer_customers__customer_id__get" method="get" path="/customers/{customer_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetCustomerCustomersCustomerIdGetRequest.new(
  customer_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.customers.get_customer_customers_customer_id_get(request: req, security: Models::Ops::GetCustomerCustomersCustomerIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                    | Type                                                                                                                         | Required                                                                                                                     | Description                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                    | [Models::Ops::GetCustomerCustomersCustomerIdGetRequest](../../models/operations/getcustomercustomerscustomeridgetrequest.md) | :heavy_check_mark:                                                                                                           | The request object to use for the request.                                                                                   |
| `security`                                                                                                                   | [Models::Ops::GetCustomerCustomersCustomerIdGetSecurity](../../models/ops/getcustomercustomerscustomeridgetsecurity.md)      | :heavy_check_mark:                                                                                                           | The security requirements to use for the request.                                                                            |

### Response

**[T.nilable(Models::Tenanted::Customer)](../../models/operations/customer.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_customer_customers_customer_id_patch

Update a customer in the resolved organization. Only the fields you send are applied. Sending any address field resets `addressStatus` to `UNVERIFIED`; the new address is validated the next time the customer is processed, not during this call. `taxRegistrations` upserts each entry on its `(countryCode, taxType)` pair and leaves unlisted registrations alone; it cannot remove one, and `null` is rejected. With `countryCode` `US` or `CA`, an unrecognized `state` is rejected with 422.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_customer_customers__customer_id__patch" method="patch" path="/customers/{customer_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdateCustomerCustomersCustomerIdPatchRequest.new(
  customer_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  customer_update: Models::Tenanted::CustomerUpdate.new(
    country_code: 'US',
    tax_registrations: [
      Models::Tenanted::CustomerTaxRegistrationWrite.new(
        country_code: 'CA',
        public_customer_tax_type_enum: Models::Tenanted::PublicCustomerTaxTypeEnum::PST,
        tax_id: '123456789RT0001'
      ),
    ]
  )
)
res = s.tenanted.customers.update_customer_customers_customer_id_patch(request: req, security: Models::Ops::UpdateCustomerCustomersCustomerIdPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                              | Type                                                                                                                                   | Required                                                                                                                               | Description                                                                                                                            |
| -------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                              | [Models::Ops::UpdateCustomerCustomersCustomerIdPatchRequest](../../models/operations/updatecustomercustomerscustomeridpatchrequest.md) | :heavy_check_mark:                                                                                                                     | The request object to use for the request.                                                                                             |
| `security`                                                                                                                             | [Models::Ops::UpdateCustomerCustomersCustomerIdPatchSecurity](../../models/ops/updatecustomercustomerscustomeridpatchsecurity.md)      | :heavy_check_mark:                                                                                                                     | The security requirements to use for the request.                                                                                      |

### Response

**[T.nilable(Models::Tenanted::Customer)](../../models/operations/customer.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## archive_customer_customers_customer_id_delete

Delete a customer. It is removed from this API: afterwards it is absent from `GET /customers` and returns 404 from every read and write, exactly as a customer that never existed does. Creating a customer again with the same `externalId` and `source` restores this one instead of making a second, so its transactions and exemptions stay attached to it. Returns 404 if the customer does not exist, is already deleted, or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="archive_customer_customers__customer_id__delete" method="delete" path="/customers/{customer_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ArchiveCustomerCustomersCustomerIdDeleteRequest.new(
  customer_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.customers.archive_customer_customers_customer_id_delete(request: req, security: Models::Ops::ArchiveCustomerCustomersCustomerIdDeleteSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))


```

### Parameters

| Parameter                                                                                                                                  | Type                                                                                                                                       | Required                                                                                                                                   | Description                                                                                                                                |
| ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                  | [Models::Ops::ArchiveCustomerCustomersCustomerIdDeleteRequest](../../models/operations/archivecustomercustomerscustomeriddeleterequest.md) | :heavy_check_mark:                                                                                                                         | The request object to use for the request.                                                                                                 |
| `security`                                                                                                                                 | [Models::Ops::ArchiveCustomerCustomersCustomerIdDeleteSecurity](../../models/ops/archivecustomercustomerscustomeriddeletesecurity.md)      | :heavy_check_mark:                                                                                                                         | The security requirements to use for the request.                                                                                          |

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## upsert_customer_tax_registration_customers_customer_id_tax_registrations_post

Create or update a tax registration. Send `countryCode` and `taxType` together to validate `taxId` against that pair; omit both to derive from `taxId` and the customer's country. Always `200`. `400` if `taxId` is invalid, mismatched, or only one field is sent. `404` if the customer doesn't exist.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="upsert_customer_tax_registration_customers__customer_id__tax_registrations_post" method="post" path="/customers/{customer_id}/tax-registrations" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpsertCustomerTaxRegistrationCustomersCustomerIdTaxRegistrationsPostRequest.new(
  customer_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  customer_tax_registration_upsert: Models::Tenanted::CustomerTaxRegistrationUpsert.new(
    tax_id: '123456789RT0001',
    country_code: 'CA',
    tax_type: Models::Tenanted::SchemasPublicCustomerTaxTypeEnum::GST_HST
  )
)
res = s.tenanted.customers.upsert_customer_tax_registration_customers_customer_id_tax_registrations_post(request: req, security: Models::Ops::UpsertCustomerTaxRegistrationCustomersCustomerIdTaxRegistrationsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                          | Type                                                                                                                                                                                               | Required                                                                                                                                                                                           | Description                                                                                                                                                                                        |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                          | [Models::Ops::UpsertCustomerTaxRegistrationCustomersCustomerIdTaxRegistrationsPostRequest](../../models/operations/upsertcustomertaxregistrationcustomerscustomeridtaxregistrationspostrequest.md) | :heavy_check_mark:                                                                                                                                                                                 | The request object to use for the request.                                                                                                                                                         |
| `security`                                                                                                                                                                                         | [Models::Ops::UpsertCustomerTaxRegistrationCustomersCustomerIdTaxRegistrationsPostSecurity](../../models/ops/upsertcustomertaxregistrationcustomerscustomeridtaxregistrationspostsecurity.md)      | :heavy_check_mark:                                                                                                                                                                                 | The security requirements to use for the request.                                                                                                                                                  |

### Response

**[T.nilable(Models::Tenanted::CustomerTaxRegistration)](../../models/operations/customertaxregistration.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |