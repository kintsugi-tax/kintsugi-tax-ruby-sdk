# Registrations

## Overview

### Available Operations

* [get_registrations_v1_registrations_get](#get_registrations_v1_registrations_get) - Get registrations
* [create_registration_v1_registrations_post](#create_registration_v1_registrations_post) - Create registration
* [get_jurisdiction_specific_fields_v1_registrations_jurisdiction_specific_fields_get](#get_jurisdiction_specific_fields_v1_registrations_jurisdiction_specific_fields_get) - Get jurisdiction specific fields
* [list_registration_jurisdictions_v1_registrations_jurisdictions_get](#list_registration_jurisdictions_v1_registrations_jurisdictions_get) - List registration jurisdictions
* [get_registration_by_id_v1_registrations_registration_id_get](#get_registration_by_id_v1_registrations_registration_id_get) - Get registration by id
* [update_registration_v1_registrations_registration_id_put](#update_registration_v1_registrations_registration_id_put) - Update registration
* [upload_registration_attachment_v1_registrations_registration_id_attachments_post](#upload_registration_attachment_v1_registrations_registration_id_attachments_post) - Upload registration attachment
* [deregister_registration_v1_registrations_registration_id_deregister_post](#deregister_registration_v1_registrations_registration_id_deregister_post) - Deregister registration
* [get_oss_countries_for_registration_v1_registrations_registration_id_oss_countries_get](#get_oss_countries_for_registration_v1_registrations_registration_id_oss_countries_get) - Get oss countries for registration

## get_registrations_v1_registrations_get

The Get Registrations API retrieves a
    paginated list of registrations.
    This API helps in tracking and managing registrations efficiently across multiple
    jurisdictions. Stored credential fields come back masked; use the reveal parameter
    of the Get Registration By ID API to read them.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_registrations_v1_registrations_get" method="get" path="/v1/registrations" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetRegistrationsV1RegistrationsGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.registrations.get_registrations_v1_registrations_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                      | Type                                                                                                                           | Required                                                                                                                       | Description                                                                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                      | [Models::Ops::GetRegistrationsV1RegistrationsGetRequest](../../models/operations/getregistrationsv1registrationsgetrequest.md) | :heavy_check_mark:                                                                                                             | The request object to use for the request.                                                                                     |

### Response

**[T.nilable(Models::V1::PageRegistrationReadWithPassword)](../../models/operations/pageregistrationreadwithpassword.md)**

### Errors

| Error Type                                                          | Status Code                                                         | Content Type                                                        |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                           | 401, 404                                                            | application/json                                                    |
| Models::V1::BackendSrcRegistrationsResponsesValidationErrorResponse | 422                                                                 | application/json                                                    |
| Models::V1::ErrorResponse                                           | 500                                                                 | application/json                                                    |
| Errors::APIError                                                    | 4XX, 5XX                                                            | \*/\*                                                               |

## create_registration_v1_registrations_post

The Create Registration API allows users to create a new registration
    for tracking and managing tax filings efficiently across multiple jurisdictions.

### Example Usage: oss

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="oss" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::DE,
    state_code: '<value>',
    state_name: '<value>',
    jurisdiction_specific_fields: {
      'business_name' => '<value>',
      'mfa_completed' => false,
      'ok_state_tax_id' => '<id>',
      'registration_type' => 'REMOTE_SELLER',
      'zip_code' => '92312-3874',
    },
    locality: 'DELTA'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_alabama

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_alabama" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::AlabamaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'AL',
    state_name: 'Alabama',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'alabama_user',
    amount_fees: 100.0,
    alabama_fields: Models::V1::AlabamaFields.new(
      alabama_registration_type: Models::V1::AlabamaRegistrationType::SALES_TAX,
      business_name: 'Acme Corp',
      sign_on_id: 'acme_sign_on',
      access_code: 'abc123',
      third_party_password: 'tp_pass',
      mfa_completed: true,
      sales_tax_id: 'ST-AL-EXAMPLE'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_arizona

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_arizona" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: nil,
  request_body: Models::V1::RegistrationCreatePayload.new(
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::MK,
    state_code: '<value>',
    state_name: '<value>',
    jurisdiction_specific_fields: {
      'business_name' => '<value>',
      'letter_id' => '<id>',
      'mfa_completed' => false,
      'registration_type' => 'RETAIL_SALES_TAX',
      'sc_sid' => '<id>',
      'sc_state_tax_id' => '<id>',
    },
    locality: 'DELTA'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_arkansas

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_arkansas" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::ArkansasRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'AR',
    state_name: 'Arkansas',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'atap_user',
    amount_fees: 100.0,
    password_plain_text: 'atap_password',
    arkansas_fields: Models::V1::ArkansasFields.new(
      arkansas_registration_type: Models::V1::ArkansasRegistrationType::REMOTE_SELLER,
      business_name: 'Acme Corp',
      ar_account_id: 'AR-123456789',
      zip_code: '72201',
      last_payment_to_state: '0.00',
      mfa_completed: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_california

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_california" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::CaliforniaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'CA',
    state_name: 'California',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'cdtfa_user',
    amount_fees: 100.0,
    password_plain_text: 'cdtfa_password',
    california_fields: Models::V1::CaliforniaFields.new(
      california_registration_type: Models::V1::CaliforniaRegistrationType::REMOTE_SELLER,
      mfa_completed: true,
      business_name: 'Acme Corp',
      sales_tax_id: 'CA-1234567890',
      cdtfa_third_party_access_security_code: 'sec-code-example'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_connecticut

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_connecticut" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: nil,
  request_body: Models::V1::ConnecticutRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'CT',
    state_name: 'Connecticut',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'ct_user',
    amount_fees: 100.0,
    password_plain_text: 'ct_password',
    connecticut_fields: Models::V1::ConnecticutFields.new(
      connecticut_registration_type: Models::V1::ConnecticutRegistrationType::SALES_TAX,
      business_name: 'Test Connecticut Biz',
      ct_tax_registration_number: 'CT-REG-999',
      registration_id: 'REG-123456',
      last_payment_to_state: '0.00',
      mfa_completed: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_district_of_columbia

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_district_of_columbia" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::DistrictOfColumbiaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'DC',
    state_name: 'District of Columbia',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'mytax_dc_user',
    amount_fees: 100.0,
    password_plain_text: 'mytax_dc_password',
    district_of_columbia_fields: Models::V1::DistrictOfColumbiaFields.new(
      mfa_completed: true,
      district_of_columbia_registration_type: Models::V1::DistrictOfColumbiaRegistrationType::SALES_AND_USE_TAX,
      business_name: 'Acme Corp District of Columbia',
      dc_state_tax_id: '123456789012',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_florida

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_florida" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'FL',
    state_name: 'Florida',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'florida_user',
    amount_fees: 100.0,
    password_plain_text: 'florida_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Florida',
      'business_partner_number' => '0001234567',
      'fl_certificate_number' => '78-8012345678-9',
      'registration_type' => 'SALES_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_georgia

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_georgia" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::GeorgiaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'GA',
    state_name: 'Georgia',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'gtc_user',
    amount_fees: 100.0,
    password_plain_text: 'gtc_password',
    georgia_fields: Models::V1::GeorgiaFields.new(
      georgia_registration_type: Models::V1::GeorgiaRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Georgia',
      sales_tax_id: 'GA-ST-12345',
      zip_code: '30301',
      last_payment_to_state: '0.00'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_hawaii

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_hawaii" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'HI',
    state_name: 'Hawaii',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'hawaii_user',
    amount_fees: 100.0,
    password_plain_text: 'hawaii_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Hawaii',
      'last_payment_to_state' => '0.00',
      'letter_id' => 'LTR-HI-001',
      'mfa_completed' => true,
      'registration_type' => 'GENERAL_EXCISE_TAX',
      'sales_tax_id' => 'HI-GE-12345',
      'third_party_access_enabled' => true,
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_idaho

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_idaho" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::IdahoRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'ID',
    state_name: 'Idaho',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'idaho_user',
    amount_fees: 100.0,
    password_plain_text: 'idaho_password',
    idaho_fields: Models::V1::IdahoFields.new(
      idaho_registration_type: Models::V1::IdahoRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Idaho',
      sales_tax_id: 'ID-ST-12345',
      access_code: 'tap-code-example'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_illinois

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_illinois" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::IllinoisRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'IL',
    state_name: 'Illinois',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'illinois_user',
    amount_fees: 100.0,
    password_plain_text: 'illinois_password',
    illinois_fields: Models::V1::IllinoisFields.new(
      illinois_registration_type: Models::V1::IllinoisRegistrationType::SALES_AND_USE_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Illinois',
      illinois_account_id: 'IL-9876543210',
      last_payment_to_state: '0.00',
      first_name: 'Jane',
      last_name: 'Smith',
      business_phone: '217-555-9876',
      st2_activated: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_indiana

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_indiana" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::IndianaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'IN',
    state_name: 'Indiana',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'indiana_user',
    amount_fees: 100.0,
    password_plain_text: 'indiana_password',
    indiana_fields: Models::V1::IndianaFields.new(
      mfa_completed: true,
      registration_type: 'SALES_TAX',
      business_name: 'Acme Corp Indiana',
      in_state_tax_id: '1234567890',
      location_id: 'LOC-IND-01',
      sales_tax_account_number: 'RST-0123456789',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_iowa

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_iowa" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::IowaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'IA',
    state_name: 'Iowa',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'iowa_user',
    amount_fees: 100.0,
    password_plain_text: 'iowa_password',
    iowa_fields: Models::V1::IowaFields.new(
      iowa_registration_type: Models::V1::IowaRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Iowa',
      iowa_account_type: Models::V1::IowaAccountType::SALES_TAX_LICENSE,
      ia_state_tax_permit_number: 'IA-PERMIT-123',
      idr_number: '1234567890'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_kansas

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_kansas" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::KansasRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'KS',
    state_name: 'Kansas',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'kansas_user',
    amount_fees: 100.0,
    password_plain_text: 'kansas_password',
    kansas_fields: Models::V1::KansasFields.new(
      kansas_registration_type: Models::V1::KansasRegistrationType::RETAILERS_SALES_TAX,
      business_name: 'Acme Corp Kansas',
      ks_state_tax_id: 'KS-TAX-001',
      access_code: 'ks-access-secret',
      third_party_access_enabled: false
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_kentucky

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_kentucky" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'KY',
    state_name: 'Kentucky',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'kentucky_user',
    amount_fees: 100.0,
    password_plain_text: 'kentucky_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Kentucky',
      'ky_state_tax_id' => 'KY-12345678',
      'mfa_completed' => true,
      'registered_via_sst' => false,
      'registration_type' => 'SALES_AND_USE_TAX',
      'third_party_access_enabled' => true,
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_legacy

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_legacy" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'TX',
    state_name: 'Texas',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    comment: 'Registering for monthly sales tax filings',
    initial_sync: false,
    amount_fees: 100.0
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_louisiana

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_louisiana" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'LA',
    state_name: 'Louisiana',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'louisiana_user',
    amount_fees: 100.0,
    password_plain_text: 'louisiana_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Louisiana',
      'la_state_tax_id' => '1234567890',
      'last_payment_to_state' => '0',
      'license_type' => 'DIRECT_MARKETER',
      'mfa_completed' => true,
      'naics_code' => '454110',
      'registered_email_address' => 'louisiana@domain.com',
      'registration_type' => 'SALES_TAX',
      'zip_code' => '70802',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_maine

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_maine" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::MaineRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'ME',
    state_name: 'Maine',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'maine_user',
    amount_fees: 100.0,
    password_plain_text: 'maine_password',
    maine_fields: Models::V1::MaineFields.new(
      mfa_completed: true,
      registration_type: 'SALES_AND_USE_TAX',
      business_name: 'Acme Corp Maine',
      me_state_tax_id: '12345678'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_maryland

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_maryland" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'MD',
    state_name: 'Maryland',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'maryland_user',
    amount_fees: 100.0,
    password_plain_text: 'maryland_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Maryland',
      'marketplace_facilitator' => false,
      'md_state_tax_id' => 'MD-12345678',
      'mfa_completed' => true,
      'registration_type' => 'SALES_AND_USE_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_massachusetts

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_massachusetts" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::MassachusettsRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'MA',
    state_name: 'Massachusetts',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'massachusetts_user',
    amount_fees: 100.0,
    password_plain_text: 'massachusetts_password',
    massachusetts_fields: Models::V1::MassachusettsFields.new(
      massachusetts_registration_type: Models::V1::MassachusettsRegistrationType::SALES_TAX,
      business_name: 'Acme Corp Massachusetts',
      ma_state_account_id: 'MA-ACCT-001',
      mfa_completed: true,
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_michigan

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_michigan" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::MichiganRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'MI',
    state_name: 'Michigan',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'michigan_user',
    amount_fees: 100.0,
    password_plain_text: 'michigan_password',
    michigan_fields: Models::V1::MichiganFields.new(
      michigan_registration_type: Models::V1::MichiganRegistrationType::SALES_TAX,
      business_name: 'Acme Corp Michigan',
      mi_state_tax_id: 'MI-ACCT-001',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_minnesota

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_minnesota" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::MinnesotaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'MN',
    state_name: 'Minnesota',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'minnesota_user',
    amount_fees: 100.0,
    password_plain_text: 'minnesota_password',
    minnesota_fields: Models::V1::MinnesotaFields.new(
      mfa_completed: true,
      registration_type: 'SALES_AND_USE_TAX',
      business_name: 'Acme Corp Minnesota',
      mn_state_tax_id: '1234567'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_mississippi

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_mississippi" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::MississippiRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'MS',
    state_name: 'Mississippi',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'mississippi_user',
    amount_fees: 100.0,
    password_plain_text: 'mississippi_password',
    mississippi_fields: Models::V1::MississippiFields.new(
      mississippi_registration_type: Models::V1::MississippiRegistrationType::SALES_AND_USE_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Mississippi',
      ms_state_tax_id: '12345678',
      mississippi_account_type: Models::V1::MississippiAccountType::SALES_TAX_LICENSE,
      letter_id: 'LTR-MS-001',
      third_party_access_enabled: false
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_missouri

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_missouri" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::MissouriRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'MO',
    state_name: 'Missouri',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'missouri_user',
    amount_fees: 100.0,
    password_plain_text: 'missouri_password',
    missouri_fields: Models::V1::MissouriFields.new(
      missouri_registration_type: Models::V1::MissouriRegistrationType::SALES_TAX,
      business_name: 'Acme Corp Missouri',
      mo_state_tax_id: 'MO-ACCT-001',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_nebraska

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_nebraska" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::NebraskaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'NE',
    state_name: 'Nebraska',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'nebraska_user',
    amount_fees: 100.0,
    password_plain_text: 'nebraska_password',
    nebraska_fields: Models::V1::NebraskaFields.new(
      nebraska_registration_type: Models::V1::NebraskaRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Nebraska',
      ne_user_id: '12345678'
    ),
    pin_plain_text: '12345'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_nevada

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_nevada" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'NV',
    state_name: 'Nevada',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'nevada_user',
    amount_fees: 100.0,
    password_plain_text: 'nevada_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Nevada',
      'mfa_completed' => true,
      'nv_state_tax_id' => '12345678',
      'registration_type' => 'SALES_AND_USE_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_new

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_new" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'TX',
    state_name: 'Texas',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    comment: 'Registering for monthly sales tax filings',
    initial_sync: false,
    amount_fees: 100.0
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_new_jersey

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_new_jersey" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::IndianaRegistrationPayload.new(
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::CY,
    state_code: '<value>',
    state_name: '<value>',
    indiana_fields: Models::V1::IndianaFields.new(
      mfa_completed: false,
      registration_type: 'SALES_TAX',
      business_name: '<value>',
      in_state_tax_id: '<id>',
      location_id: '<id>',
      sales_tax_account_number: '<value>',
      third_party_access_enabled: false
    ),
    locality: 'DELTA'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_new_mexico

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_new_mexico" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'NM',
    state_name: 'New Mexico',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'new_mexico_user',
    amount_fees: 100.0,
    password_plain_text: 'new_mexico_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp New Mexico',
      'mfa_completed' => true,
      'nm_state_tax_id' => '03-123456-001',
      'registration_type' => 'GROSS_RECEIPTS_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_new_york

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_new_york" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'NY',
    state_name: 'New York',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'new_york_user',
    amount_fees: 100.0,
    password_plain_text: 'new_york_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp New York',
      'ny_state_tax_id' => '123456789',
      'registration_type' => 'SALES_AND_USE_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_north_carolina

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_north_carolina" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'NC',
    state_name: 'North Carolina',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'north_carolina_user',
    amount_fees: 100.0,
    password_plain_text: 'north_carolina_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp North Carolina',
      'contact_email' => 'jane.smith@example.com',
      'contact_name' => 'Jane Smith',
      'contact_phone' => '919-555-0100',
      'nc_state_tax_id' => 'NC-ACCT-001',
      'registration_type' => 'SALES_AND_USE_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_north_dakota

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_north_dakota" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'ND',
    state_name: 'North Dakota',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'north_dakota_user',
    amount_fees: 100.0,
    password_plain_text: 'north_dakota_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp North Dakota',
      'letter_id' => 'L9999999999',
      'mfa_completed' => true,
      'nd_state_tax_id' => 'ND-123456',
      'registration_type' => 'SALES_AND_USE_TAX',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_ohio

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_ohio" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'OH',
    state_name: 'Ohio',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'ohio_user',
    amount_fees: 100.0,
    password_plain_text: 'ohio_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Ohio',
      'mfa_completed' => true,
      'oh_state_tax_id' => '99-123456',
      'registration_type' => 'SALES_AND_USE_TAX',
      'third_party_access_enabled' => true,
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_oklahoma

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_oklahoma" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'OK',
    state_name: 'Oklahoma',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'oklahoma_user',
    amount_fees: 100.0,
    password_plain_text: 'oklahoma_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Oklahoma',
      'mfa_completed' => true,
      'ok_state_tax_id' => '1234567890',
      'registration_type' => 'SALES_TAX',
      'zip_code' => '73102',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_pennsylvania

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_pennsylvania" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'PA',
    state_name: 'Pennsylvania',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'pennsylvania_user',
    amount_fees: 100.0,
    password_plain_text: 'pennsylvania_password',
    jurisdiction_specific_fields: {
      'account_id' => '1234567890',
      'account_type' => 'ACCOUNT_ID',
      'account_validation_method' => 'LETTER_ID',
      'account_validation_value' => 'L1234567890',
      'business_name' => 'Acme Corp Pennsylvania',
      'identification_number' => '12-3456789',
      'identification_type' => 'FEIN',
      'mfa_completed' => true,
      'pa_state_tax_id' => '12345678',
      'registration_type' => 'SALES_AND_USE_TAX',
      'sales_and_use_account_id' => '12345678901',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_rhode_island

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_rhode_island" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'RI',
    state_name: 'Rhode Island',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'rhode_island_user',
    amount_fees: 100.0,
    password_plain_text: 'rhode_island_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp Rhode Island',
      'mfa_completed' => true,
      'registration_type' => 'SALES_AND_USE_TAX',
      'ri_sales_filing_id' => '123456789',
      'ri_state_tax_id' => 'RI-123456',
      'third_party_access_enabled' => true,
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_south_carolina

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_south_carolina" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'SC',
    state_name: 'South Carolina',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'south_carolina_user',
    amount_fees: 100.0,
    password_plain_text: 'south_carolina_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp South Carolina',
      'letter_id' => 'L9999999999',
      'mfa_completed' => true,
      'registration_type' => 'RETAIL_SALES_TAX',
      'sc_sid' => '87654321',
      'sc_state_tax_id' => '12345678',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_south_dakota

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_south_dakota" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::RegistrationCreatePayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'SD',
    state_name: 'South Dakota',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'south_dakota_user',
    amount_fees: 100.0,
    password_plain_text: 'south_dakota_password',
    jurisdiction_specific_fields: {
      'business_name' => 'Acme Corp South Dakota',
      'registration_type' => 'SALES_AND_USE_TAX',
      'sd_state_tax_id' => '1234-5678-ST',
    }
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_tennessee

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_tennessee" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::TennesseeRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'TN',
    state_name: 'Tennessee',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'tennessee_user',
    amount_fees: 100.0,
    password_plain_text: 'tennessee_password',
    tennessee_fields: Models::V1::TennesseeFields.new(
      tennessee_registration_type: Models::V1::TennesseeRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Tennessee',
      tn_state_tax_id: 'TN-ACCT-001',
      zip_code: '37201',
      letter_id: 'L1234567890'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_texas

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_texas" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: nil,
  request_body: Models::V1::TexasRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'TX',
    state_name: 'Texas',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'texas_user',
    amount_fees: 100.0,
    password_plain_text: 'texas_password',
    texas_fields: Models::V1::TexasFields.new(
      texas_registration_type: Models::V1::TexasRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Texas',
      texas_taxpayer_number: '12345678901',
      webfile_number: 'RT888777',
      registered_location_number: 'LOC-9',
      registered_address: '400 W Commerce St, Dallas TX 75208'
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_utah

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_utah" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: nil,
  request_body: Models::V1::UtahRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'UT',
    state_name: 'Utah',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'utah_user',
    amount_fees: 100.0,
    password_plain_text: 'utah_password',
    utah_fields: Models::V1::UtahFields.new(
      utah_registration_type: Models::V1::UtahRegistrationType::SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Utah',
      ut_state_tax_id: 'UT-9876543210'
    ),
    pin_plain_text: '654321'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_vermont

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_vermont" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::VermontRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'VT',
    state_name: 'Vermont',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'vermont_user',
    amount_fees: 100.0,
    password_plain_text: 'vermont_password',
    vermont_fields: Models::V1::VermontFields.new(
      mfa_completed: true,
      vermont_registration_type: Models::V1::VermontRegistrationType::SALES_TAX,
      business_name: 'Acme Corp Vermont',
      vt_state_tax_id: 'SUT-12345678',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_virginia

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_virginia" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::VirginiaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'VA',
    state_name: 'Virginia',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'virginia_user',
    amount_fees: 100.0,
    password_plain_text: 'virginia_password',
    virginia_fields: Models::V1::VirginiaFields.new(
      virginia_registration_type: Models::V1::VirginiaRegistrationType::RETAIL_SALES_TAX,
      mfa_completed: true,
      business_name: 'Acme Corp Virginia',
      va_state_tax_id: '54-9876543',
      third_party_access_enabled: false
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_washington

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_washington" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::WashingtonRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'WA',
    state_name: 'Washington',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'washington_user',
    amount_fees: 100.0,
    password_plain_text: 'washington_password',
    washington_fields: Models::V1::WashingtonFields.new(
      mfa_completed: true,
      registration_type: 'EXCISE_TAX',
      business_name: 'Acme Corp Washington',
      wa_state_tax_id: '600123456',
      litter_tax_required: false,
      excise_account_linked: true,
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_west_virginia

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_west_virginia" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::WestVirginiaRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'WV',
    state_name: 'West Virginia',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'west_virginia_user',
    amount_fees: 100.0,
    password_plain_text: 'west_virginia_password',
    west_virginia_fields: Models::V1::WestVirginiaFields.new(
      mfa_completed: true,
      west_virginia_registration_type: Models::V1::WestVirginiaRegistrationType::SALES_AND_USE_TAX,
      business_name: 'Acme Corp West Virginia',
      wv_state_tax_id: 'WV-12345678',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_wisconsin

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_wisconsin" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::WisconsinRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'WI',
    state_name: 'Wisconsin',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'wisconsin_user',
    amount_fees: 100.0,
    password_plain_text: 'wisconsin_password',
    wisconsin_fields: Models::V1::WisconsinFields.new(
      mfa_completed: true,
      wisconsin_registration_type: Models::V1::WisconsinRegistrationType::SALES_AND_USE_TAX,
      business_name: 'Acme Corp Wisconsin',
      wi_state_tax_id: 'WI-12345678',
      third_party_access_enabled: true
    )
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: regular_wyoming

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="regular_wyoming" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::WyomingRegistrationPayload.new(
    registration_date: Date.parse('2025-02-01'),
    registration_email: 'example@domain.com',
    auto_registered: true,
    do_not_file: false,
    is_pre_collecting: false,
    country_code_enum: Models::V1::CountryCodeEnum::US,
    state_code: 'WY',
    state_name: 'Wyoming',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    username: 'wyoming_user',
    amount_fees: 100.0,
    password_plain_text: 'wyoming_password',
    wyoming_fields: Models::V1::WyomingFields.new(
      registration_type: 'SALES_AND_USE_TAX',
      business_name: 'Acme Corp Wyoming',
      wy_state_tax_id: 'WY-ACCT-001'
    ),
    pin_plain_text: 'wy-pin-1234'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: sst

<!-- UsageSnippet language="ruby" operationID="create_registration_v1_registrations_post" method="post" path="/v1/registrations" example="sst" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateRegistrationV1RegistrationsPostRequest.new(
  x_organization_id: '<id>',
  request_body: Models::V1::SSTRegistrationCreatePayload.new(
    password_plain_text: 'sst_pass',
    password_metadata_plain_text: '{"q":"a"}',
    username: 'sst_user'
  )
)
res = s.registrations.create_registration_v1_registrations_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                            | Type                                                                                                                                 | Required                                                                                                                             | Description                                                                                                                          |
| ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                            | [Models::Ops::CreateRegistrationV1RegistrationsPostRequest](../../models/operations/createregistrationv1registrationspostrequest.md) | :heavy_check_mark:                                                                                                                   | The request object to use for the request.                                                                                           |

### Response

**[T.nilable(Models::V1::RegistrationRead)](../../models/operations/registrationread.md)**

### Errors

| Error Type                                                          | Status Code                                                         | Content Type                                                        |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                           | 401, 409                                                            | application/json                                                    |
| Models::V1::BackendSrcRegistrationsResponsesValidationErrorResponse | 422                                                                 | application/json                                                    |
| Models::V1::ErrorResponse                                           | 500                                                                 | application/json                                                    |
| Errors::APIError                                                    | 4XX, 5XX                                                            | \*/\*                                                               |

## get_jurisdiction_specific_fields_v1_registrations_jurisdiction_specific_fields_get

Returns the JSON Schema and UI metadata for a state-specific registration form, and the tax types that can be imported there.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_jurisdiction_specific_fields_v1_registrations_jurisdiction_specific_fields_get" method="get" path="/v1/registrations/jurisdiction-specific-fields" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetJurisdictionSpecificFieldsV1RegistrationsJurisdictionSpecificFieldsGetRequest.new(
  country_code: 'MH',
  state_code: '<value>',
  x_organization_id: 'org_12345'
)
res = s.registrations.get_jurisdiction_specific_fields_v1_registrations_jurisdiction_specific_fields_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                    | Type                                                                                                                                                                                                         | Required                                                                                                                                                                                                     | Description                                                                                                                                                                                                  |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                                                    | [Models::Ops::GetJurisdictionSpecificFieldsV1RegistrationsJurisdictionSpecificFieldsGetRequest](../../models/operations/getjurisdictionspecificfieldsv1registrationsjurisdictionspecificfieldsgetrequest.md) | :heavy_check_mark:                                                                                                                                                                                           | The request object to use for the request.                                                                                                                                                                   |

### Response

**[T.nilable(Models::V1::CustomerJurisdictionSpecificFieldsResponse)](../../models/operations/customerjurisdictionspecificfieldsresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_registration_jurisdictions_v1_registrations_jurisdictions_get

Distinct registration jurisdictions (country + state) for filter dropdowns. Non-SST only. Default status__in matches GET /registrations (all statuses).

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_registration_jurisdictions_v1_registrations_jurisdictions_get" method="get" path="/v1/registrations/jurisdictions" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::ListRegistrationJurisdictionsV1RegistrationsJurisdictionsGetRequest.new(
  x_organization_id: 'org_12345'
)
res = s.registrations.list_registration_jurisdictions_v1_registrations_jurisdictions_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                          | Type                                                                                                                                                                               | Required                                                                                                                                                                           | Description                                                                                                                                                                        |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                          | [Models::Ops::ListRegistrationJurisdictionsV1RegistrationsJurisdictionsGetRequest](../../models/operations/listregistrationjurisdictionsv1registrationsjurisdictionsgetrequest.md) | :heavy_check_mark:                                                                                                                                                                 | The request object to use for the request.                                                                                                                                         |

### Response

**[T.nilable(T::Array[Models::V1::RegistrationJurisdictionOptionRead])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_registration_by_id_v1_registrations_registration_id_get

The Get Registration By ID API retrieves a single registration record
    based on its unique identifier.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_registration_by_id_v1_registrations__registration_id__get" method="get" path="/v1/registrations/{registration_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetRegistrationByIdV1RegistrationsRegistrationIdGetRequest.new(
  registration_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.registrations.get_registration_by_id_v1_registrations_registration_id_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                        | Type                                                                                                                                                             | Required                                                                                                                                                         | Description                                                                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                        | [Models::Ops::GetRegistrationByIdV1RegistrationsRegistrationIdGetRequest](../../models/operations/getregistrationbyidv1registrationsregistrationidgetrequest.md) | :heavy_check_mark:                                                                                                                                               | The request object to use for the request.                                                                                                                       |

### Response

**[T.nilable(Models::V1::RegistrationRead)](../../models/operations/registrationread.md)**

### Errors

| Error Type                                                          | Status Code                                                         | Content Type                                                        |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                           | 401, 403                                                            | application/json                                                    |
| Models::V1::BackendSrcRegistrationsResponsesValidationErrorResponse | 422                                                                 | application/json                                                    |
| Models::V1::ErrorResponse                                           | 500                                                                 | application/json                                                    |
| Errors::APIError                                                    | 4XX, 5XX                                                            | \*/\*                                                               |

## update_registration_v1_registrations_registration_id_put

The Update Registration API allows you to modify
    an existing registration using its unique registration_id. Sending a value for,
    or clearing, a credential that is already stored (username, password, security
    questions or a portal access code) needs an Owner of the organization or a
    Kintsugi Portfolio user who can open it. An API key counts as the user it belongs
    to, and a service key as the user who created it. Other callers, and automated
    assistant integrations, get 403, even when the value matches the stored one.
    Any caller who can edit the registration may fill a credential that has no
    stored value, except that a stored password also guards the username and security
    questions. A masked username sent back unchanged is ignored. A password made
    only of asterisks, the mask a read shows, gets 400. Stored credential fields in the
    response come back masked.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_registration_v1_registrations__registration_id__put" method="put" path="/v1/registrations/{registration_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::UpdateRegistrationV1RegistrationsRegistrationIdPutRequest.new(
  registration_id: '<id>',
  x_organization_id: 'org_12345',
  registration_update_api: Models::V1::RegistrationUpdateAPI.new(
    registration_date: Date.parse('2025-03-01'),
    registration_email: 'example@domain.com',
    registration_requested: DateTime.iso8601('2025-02-18T19:43:32.684802'),
    auto_registered: true,
    registrations_regime: Models::V1::RegistrationsRegimeEnum::STANDARD,
    change_regime_status: Models::V1::ChangeRegimeStatusEnum::REQUESTED,
    username: 'User Name',
    filing_frequency: Models::V1::FilingFrequencyEnum::MONTHLY,
    create_filings_from: Date.parse('2025-03-01'),
    is_approaching: false,
    comment: 'Updated registration for compliance',
    vda: false
  )
)
res = s.registrations.update_registration_v1_registrations_registration_id_put(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                      | Type                                                                                                                                                           | Required                                                                                                                                                       | Description                                                                                                                                                    |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                      | [Models::Ops::UpdateRegistrationV1RegistrationsRegistrationIdPutRequest](../../models/operations/updateregistrationv1registrationsregistrationidputrequest.md) | :heavy_check_mark:                                                                                                                                             | The request object to use for the request.                                                                                                                     |

### Response

**[T.nilable(Models::V1::RegistrationRead)](../../models/operations/registrationread.md)**

### Errors

| Error Type                                                          | Status Code                                                         | Content Type                                                        |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                           | 401, 403                                                            | application/json                                                    |
| Models::V1::BackendSrcRegistrationsResponsesValidationErrorResponse | 422                                                                 | application/json                                                    |
| Models::V1::ErrorResponse                                           | 500                                                                 | application/json                                                    |
| Errors::APIError                                                    | 4XX, 5XX                                                            | \*/\*                                                               |

## upload_registration_attachment_v1_registrations_registration_id_attachments_post

Upload an attachment for a specific registration.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="upload_registration_attachment_v1_registrations__registration_id__attachments_post" method="post" path="/v1/registrations/{registration_id}/attachments" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::UploadRegistrationAttachmentV1RegistrationsRegistrationIdAttachmentsPostRequest.new(
  registration_id: '<id>',
  x_organization_id: 'org_12345',
  body_upload_registration_attachment_v1_registrations_registration_id_attachments_post: Models::V1::BodyUploadRegistrationAttachmentV1RegistrationsRegistrationIdAttachmentsPost.new(
    file: Models::V1::BodyUploadRegistrationAttachmentV1RegistrationsRegistrationIdAttachmentsPostFile.new(
      file_name: 'example.file',
      content: File.binread('example.file')
    )
  )
)
res = s.registrations.upload_registration_attachment_v1_registrations_registration_id_attachments_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                  | Type                                                                                                                                                                                                       | Required                                                                                                                                                                                                   | Description                                                                                                                                                                                                |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                                  | [Models::Ops::UploadRegistrationAttachmentV1RegistrationsRegistrationIdAttachmentsPostRequest](../../models/operations/uploadregistrationattachmentv1registrationsregistrationidattachmentspostrequest.md) | :heavy_check_mark:                                                                                                                                                                                         | The request object to use for the request.                                                                                                                                                                 |

### Response

**[T.nilable(Models::V1::Attachment)](../../models/operations/attachment.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## deregister_registration_v1_registrations_registration_id_deregister_post

Deregister an existing registration. Stored credential fields in the
    response come back masked.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="deregister_registration_v1_registrations__registration_id__deregister_post" method="post" path="/v1/registrations/{registration_id}/deregister" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::DeregisterRegistrationV1RegistrationsRegistrationIdDeregisterPostRequest.new(
  registration_id: 'regs_123456',
  x_organization_id: 'org_12345',
  deregister_registration_request: Models::V1::DeregisterRegistrationRequest.new(
    closure_date: Date.parse('2026-01-04'),
    deregistration_reason_enum: Models::V1::DeregistrationReasonEnum::CLOSING_NEXUS_IN_STATE,
    final_return_acknowledged: true
  )
)
res = s.registrations.deregister_registration_v1_registrations_registration_id_deregister_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                    | Type                                                                                                                                                                                         | Required                                                                                                                                                                                     | Description                                                                                                                                                                                  |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                    | [Models::Ops::DeregisterRegistrationV1RegistrationsRegistrationIdDeregisterPostRequest](../../models/operations/deregisterregistrationv1registrationsregistrationidderegisterpostrequest.md) | :heavy_check_mark:                                                                                                                                                                           | The request object to use for the request.                                                                                                                                                   |

### Response

**[T.nilable(Models::V1::RegistrationRead)](../../models/operations/registrationread.md)**

### Errors

| Error Type                                                          | Status Code                                                         | Content Type                                                        |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Models::V1::ErrorResponse                                           | 401                                                                 | application/json                                                    |
| Models::V1::BackendSrcRegistrationsResponsesValidationErrorResponse | 422                                                                 | application/json                                                    |
| Models::V1::ErrorResponse                                           | 500                                                                 | application/json                                                    |
| Errors::APIError                                                    | 4XX, 5XX                                                            | \*/\*                                                               |

## get_oss_countries_for_registration_v1_registrations_registration_id_oss_countries_get

Get all OSS countries for a specific registration. This endpoint returns
    a list of EU countries that are covered by the OSS registration.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_oss_countries_for_registration_v1_registrations__registration_id__oss_countries_get" method="get" path="/v1/registrations/{registration_id}/oss-countries" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetOssCountriesForRegistrationV1RegistrationsRegistrationIdOssCountriesGetRequest.new(
  registration_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.registrations.get_oss_countries_for_registration_v1_registrations_registration_id_oss_countries_get(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                     | Type                                                                                                                                                                                                          | Required                                                                                                                                                                                                      | Description                                                                                                                                                                                                   |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                                                     | [Models::Ops::GetOssCountriesForRegistrationV1RegistrationsRegistrationIdOssCountriesGetRequest](../../models/operations/getosscountriesforregistrationv1registrationsregistrationidosscountriesge_c3c31e.md) | :heavy_check_mark:                                                                                                                                                                                            | The request object to use for the request.                                                                                                                                                                    |

### Response

**[T.nilable(T::Array[Models::V1::OssRegistrationCountryRead])](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |