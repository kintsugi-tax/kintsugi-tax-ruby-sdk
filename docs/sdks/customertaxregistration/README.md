# CustomerTaxRegistration

## Overview

### Available Operations

* [upsert_customer_tax_registration_v1_customers_customer_id_tax_registrations_post](#upsert_customer_tax_registration_v1_customers_customer_id_tax_registrations_post) - Upsert customer tax registration

## upsert_customer_tax_registration_v1_customers_customer_id_tax_registrations_post

Creates or updates a customer tax registration record. If a registration already exists
    for this customer with the same tax type and country code, it will be updated.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="upsert_customer_tax_registration_v1_customers__customer_id__tax_registrations_post" method="post" path="/v1/customers/{customer_id}/tax-registrations" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::UpsertCustomerTaxRegistrationV1CustomersCustomerIdTaxRegistrationsPostRequest.new(
  customer_id: '<id>',
  x_organization_id: 'org_12345',
  customer_tax_registration_create_update: Models::V1::CustomerTaxRegistrationCreateUpdate.new(
    tax_id: '1234567890'
  )
)
res = s.customer_tax_registration.upsert_customer_tax_registration_v1_customers_customer_id_tax_registrations_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                              | Type                                                                                                                                                                                                   | Required                                                                                                                                                                                               | Description                                                                                                                                                                                            |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                                              | [Models::Ops::UpsertCustomerTaxRegistrationV1CustomersCustomerIdTaxRegistrationsPostRequest](../../models/operations/upsertcustomertaxregistrationv1customerscustomeridtaxregistrationspostrequest.md) | :heavy_check_mark:                                                                                                                                                                                     | The request object to use for the request.                                                                                                                                                             |

### Response

**[T.nilable(Models::V1::CustomerTaxRegistrationRead)](../../models/operations/customertaxregistrationread.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |