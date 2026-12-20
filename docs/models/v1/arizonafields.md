# ArizonaFields

State-specific fields for Arizona TPT registration import.


## Fields

| Field                                                                                 | Type                                                                                  | Required                                                                              | Description                                                                           |
| ------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| `arizona_registration_type`                                                           | [Models::V1::ArizonaRegistrationType](../../models/shared/arizonaregistrationtype.md) | :heavy_check_mark:                                                                    | N/A                                                                                   |
| `mfa_completed`                                                                       | *T.nilable(T::Boolean)*                                                               | :heavy_minus_sign:                                                                    | Whether the customer has completed MFA setup in their Arizona AZTaxes.gov account.    |
| `business_name`                                                                       | *::String*                                                                            | :heavy_check_mark:                                                                    | Business name as registered with the state of Arizona.                                |
| `sales_tax_id`                                                                        | *::String*                                                                            | :heavy_check_mark:                                                                    | Arizona state-issued sales tax number (AZ State Tax ID).                              |
| `location_id`                                                                         | *::String*                                                                            | :heavy_check_mark:                                                                    | Business location ID as shown in AZTaxes.gov.                                         |