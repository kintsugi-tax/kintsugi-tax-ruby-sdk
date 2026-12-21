# AddressesUpdate

Any subset of company / business / mailing addresses.


## Fields

| Field                                                                                            | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `company`                                                                                        | [T.nilable(Models::Tenanted::CompanyAddressUpdate)](../../models/shared/companyaddressupdate.md) | :heavy_minus_sign:                                                                               | Legal / company address. Absent means no change.                                                 |
| `business`                                                                                       | [T.nilable(Models::Tenanted::AddressUpdate)](../../models/shared/addressupdate.md)               | :heavy_minus_sign:                                                                               | Primary business address. Absent means no change.                                                |
| `mailing`                                                                                        | [T.nilable(Models::Tenanted::AddressUpdate)](../../models/shared/addressupdate.md)               | :heavy_minus_sign:                                                                               | Mailing address. Absent means no change.                                                         |