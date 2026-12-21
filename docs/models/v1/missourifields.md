# MissouriFields

State-specific fields for Missouri portal registration import (MyTax Missouri).


## Fields

| Field                                                                                   | Type                                                                                    | Required                                                                                | Description                                                                             |
| --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| `missouri_registration_type`                                                            | [Models::V1::MissouriRegistrationType](../../models/shared/missouriregistrationtype.md) | :heavy_check_mark:                                                                      | N/A                                                                                     |
| `business_name`                                                                         | *::String*                                                                              | :heavy_check_mark:                                                                      | State-registered business name as shown in MyTax Missouri.                              |
| `mo_state_tax_id`                                                                       | *::String*                                                                              | :heavy_check_mark:                                                                      | Missouri state-issued tax identification number (MO State Tax ID).                      |
| `third_party_access_enabled`                                                            | *T.nilable(T::Boolean)*                                                                 | :heavy_minus_sign:                                                                      | Whether third-party access has been granted to Kintsugi in MyTax Missouri.              |