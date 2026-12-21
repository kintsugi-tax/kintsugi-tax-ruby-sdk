# RelatedTransactions

The set of transactions related to a requested transaction.


## Fields

| Field                                                                                       | Type                                                                                        | Required                                                                                    | Description                                                                                 |
| ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| `items`                                                                                     | T::Array<[Models::Tenanted::RelatedTransaction](../../models/shared/relatedtransaction.md)> | :heavy_minus_sign:                                                                          | Transactions related to the requested one; empty when there are none.                       |