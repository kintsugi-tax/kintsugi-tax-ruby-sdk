# Tenanted.Addresses

## Overview

### Available Operations

* [suggest_addresses_addresses_suggestions_post](#suggest_addresses_addresses_suggestions_post) - Suggest addresses for a partial input
* [validate_address_addresses_validate_post](#validate_address_addresses_validate_post) - Validate and enrich an address

## suggest_addresses_addresses_suggestions_post

Return a list of suggested addresses that match a partial or ambiguous input, to power address autocomplete. The list is empty when there are no matches. Returns 400 if the country is not supported, and 503 if the address validation service is temporarily unavailable.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="suggest_addresses_addresses_suggestions_post" method="post" path="/addresses/suggestions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::SuggestAddressesAddressesSuggestionsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  address_suggestions_request: Models::Tenanted::AddressSuggestionsRequest.new(
    country_code: 'US'
  )
)
res = s.tenanted.addresses.suggest_addresses_addresses_suggestions_post(request: req, security: Models::Ops::SuggestAddressesAddressesSuggestionsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                  | Type                                                                                                                                       | Required                                                                                                                                   | Description                                                                                                                                |
| ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                  | [Models::Ops::SuggestAddressesAddressesSuggestionsPostRequest](../../models/operations/suggestaddressesaddressessuggestionspostrequest.md) | :heavy_check_mark:                                                                                                                         | The request object to use for the request.                                                                                                 |
| `security`                                                                                                                                 | [Models::Ops::SuggestAddressesAddressesSuggestionsPostSecurity](../../models/ops/suggestaddressesaddressessuggestionspostsecurity.md)      | :heavy_check_mark:                                                                                                                         | The security requirements to use for the request.                                                                                          |

### Response

**[T.nilable(T::Array[Models::Tenanted::AddressSuggestion])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## validate_address_addresses_validate_post

Validate an address and return the standardized, enriched version of it along with whether it verified and which fields were added or corrected. The address is validated against postal reference data; components such as `county` are filled in when they can be. Returns 400 if the country is not supported, and 503 if the address validation service is temporarily unavailable.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="validate_address_addresses_validate_post" method="post" path="/addresses/validate" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ValidateAddressAddressesValidatePostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  address_validation_request: Models::Tenanted::AddressValidationRequest.new(
    country_code: 'US'
  )
)
res = s.tenanted.addresses.validate_address_addresses_validate_post(request: req, security: Models::Ops::ValidateAddressAddressesValidatePostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                          | Type                                                                                                                               | Required                                                                                                                           | Description                                                                                                                        |
| ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                          | [Models::Ops::ValidateAddressAddressesValidatePostRequest](../../models/operations/validateaddressaddressesvalidatepostrequest.md) | :heavy_check_mark:                                                                                                                 | The request object to use for the request.                                                                                         |
| `security`                                                                                                                         | [Models::Ops::ValidateAddressAddressesValidatePostSecurity](../../models/ops/validateaddressaddressesvalidatepostsecurity.md)      | :heavy_check_mark:                                                                                                                 | The security requirements to use for the request.                                                                                  |

### Response

**[T.nilable(Models::Tenanted::AddressValidationResult)](../../models/operations/addressvalidationresult.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |