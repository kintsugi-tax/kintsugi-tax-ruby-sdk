# GetJurisdictionSpecificFieldsV1RegistrationsJurisdictionSpecificFieldsGetRequest


## Fields

| Field                                                         | Type                                                          | Required                                                      | Description                                                   | Example                                                       |
| ------------------------------------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------- |
| `country_code`                                                | *::String*                                                    | :heavy_check_mark:                                            | ISO 3166-1 alpha-2 country code (e.g., US).                   |                                                               |
| `state_code`                                                  | *::String*                                                    | :heavy_check_mark:                                            | State/province code (e.g., AL, LA).                           |                                                               |
| `x_organization_id`                                           | *T.nilable(::String)*                                         | :heavy_check_mark:                                            | The unique identifier for the organization making the request | org_12345                                                     |