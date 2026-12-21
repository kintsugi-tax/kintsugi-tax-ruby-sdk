# MichiganFields

State-specific fields for Michigan registration import (Michigan Treasury Online / MTO).


## Fields

| Field                                                                                      | Type                                                                                       | Required                                                                                   | Description                                                                                |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| `michigan_registration_type`                                                               | [Models::V1::MichiganRegistrationType](../../models/shared/michiganregistrationtype.md)    | :heavy_check_mark:                                                                         | N/A                                                                                        |
| `business_name`                                                                            | *::String*                                                                                 | :heavy_check_mark:                                                                         | State-registered business name as shown in Michigan Treasury Online (MTO).                 |
| `mi_state_tax_id`                                                                          | *::String*                                                                                 | :heavy_check_mark:                                                                         | Michigan state-issued tax identification number (MI State Tax ID).                         |
| `third_party_access_enabled`                                                               | *T.nilable(T::Boolean)*                                                                    | :heavy_minus_sign:                                                                         | Whether third-party access has been granted to Kintsugi in Michigan Treasury Online (MTO). |