# IdahoFields

State-specific fields for Idaho TAP portal registration import.


## Fields

| Field                                                                             | Type                                                                              | Required                                                                          | Description                                                                       |
| --------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| `idaho_registration_type`                                                         | [Models::V1::IdahoRegistrationType](../../models/shared/idahoregistrationtype.md) | :heavy_check_mark:                                                                | N/A                                                                               |
| `mfa_completed`                                                                   | *T.nilable(T::Boolean)*                                                           | :heavy_minus_sign:                                                                | Whether the customer has completed MFA setup in their Idaho tax account.          |
| `business_name`                                                                   | *::String*                                                                        | :heavy_check_mark:                                                                | Business name as registered with the Idaho State Tax Commission.                  |
| `sales_tax_id`                                                                    | *::String*                                                                        | :heavy_check_mark:                                                                | Idaho State Tax ID.                                                               |
| `access_code`                                                                     | *T.nilable(::String)*                                                             | :heavy_minus_sign:                                                                | Customers add this in registration credentials after the Idaho                    |