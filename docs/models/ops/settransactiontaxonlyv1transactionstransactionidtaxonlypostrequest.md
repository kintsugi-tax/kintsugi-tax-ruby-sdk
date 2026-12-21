# SetTransactionTaxOnlyV1TransactionsTransactionIdTaxOnlyPostRequest


## Fields

| Field                                                             | Type                                                              | Required                                                          | Description                                                       | Example                                                           |
| ----------------------------------------------------------------- | ----------------------------------------------------------------- | ----------------------------------------------------------------- | ----------------------------------------------------------------- | ----------------------------------------------------------------- |
| `transaction_id`                                                  | *::String*                                                        | :heavy_check_mark:                                                | N/A                                                               |                                                                   |
| `x_organization_id`                                               | *T.nilable(::String)*                                             | :heavy_check_mark:                                                | The unique identifier for the organization making the request     | org_12345                                                         |
| `tax_only_update`                                                 | [Models::V1::TaxOnlyUpdate](../../models/shared/taxonlyupdate.md) | :heavy_check_mark:                                                | N/A                                                               |                                                                   |