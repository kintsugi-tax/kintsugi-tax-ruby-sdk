# TransactionCustomerWrite

Buyer details to attach when creating or updating a transaction.


## Fields

| Field                                                                                       | Type                                                                                        | Required                                                                                    | Description                                                                                 |
| ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| `external_id`                                                                               | *T.nilable(::String)*                                                                       | :heavy_minus_sign:                                                                          | Your stable identifier for the customer. Omit or send `null` when the transaction has none. |
| `name`                                                                                      | *T.nilable(::String)*                                                                       | :heavy_minus_sign:                                                                          | Customer name.                                                                              |
| `email`                                                                                     | *T.nilable(::String)*                                                                       | :heavy_minus_sign:                                                                          | Customer email.                                                                             |
| `company_name`                                                                              | *T.nilable(::String)*                                                                       | :heavy_minus_sign:                                                                          | Customer company name.                                                                      |