# OrganizationDetailsPatch

Partial update. Omitted sections and fields are unchanged. Unknown fields rejected.


## Fields

| Field                                                                                              | Type                                                                                               | Required                                                                                           | Description                                                                                        |
| -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| `business_details`                                                                                 | [T.nilable(Models::Tenanted::BusinessDetailsUpdate)](../../models/shared/businessdetailsupdate.md) | :heavy_minus_sign:                                                                                 | Identity and non-address business fields. Absent means no change.                                  |
| `addresses`                                                                                        | [T.nilable(Models::Tenanted::AddressesUpdate)](../../models/shared/addressesupdate.md)             | :heavy_minus_sign:                                                                                 | Company, business, and/or mailing addresses. Absent means no change.                               |
| `contact`                                                                                          | [T.nilable(Models::Tenanted::ContactUpdate)](../../models/shared/contactupdate.md)                 | :heavy_minus_sign:                                                                                 | Primary business contact (no SSN or driver's license). Absent means no change.                     |