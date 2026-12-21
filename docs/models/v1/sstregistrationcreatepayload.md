# SSTRegistrationCreatePayload


## Fields

| Field                                                              | Type                                                               | Required                                                           | Description                                                        |
| ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ |
| `registration_import_type`                                         | *T.nilable(::String)*                                              | :heavy_minus_sign:                                                 | Specifies this is an SST registration import.                      |
| `password_plain_text`                                              | *T.nilable(::String)*                                              | :heavy_minus_sign:                                                 | The plaintext password for accessing the tax registration account. |
| `password_metadata_plain_text`                                     | *T.nilable(::String)*                                              | :heavy_minus_sign:                                                 | Metadata related to the password.                                  |
| `username`                                                         | *T.nilable(::String)*                                              | :heavy_minus_sign:                                                 | Username for accessing the tax registration account.               |
| `request_id`                                                       | *T.nilable(::String)*                                              | :heavy_minus_sign:                                                 | Optional client-minted id for this confirm attempt.                |