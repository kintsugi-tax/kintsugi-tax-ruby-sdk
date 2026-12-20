# RegistrationOssCountryList

The EU member states an OSS registration covers.


## Fields

| Field                                                                                                     | Type                                                                                                      | Required                                                                                                  | Description                                                                                               |
| --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| `oss_countries`                                                                                           | T::Array<[Models::Tenanted::RegistrationOssCountry](../../models/shared/registrationosscountry.md)>       | :heavy_check_mark:                                                                                        | EU member states covered by this OSS registration. Empty for a registration that is not an EU OSS scheme. |