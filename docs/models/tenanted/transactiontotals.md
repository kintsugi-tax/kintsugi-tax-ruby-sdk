# TransactionTotals

Transaction counts summed across a nexus's measurement windows.


## Fields

| Field                                            | Type                                             | Required                                         | Description                                      |
| ------------------------------------------------ | ------------------------------------------------ | ------------------------------------------------ | ------------------------------------------------ |
| `total`                                          | *::Integer*                                      | :heavy_check_mark:                               | Transactions in the summed windows.              |
| `included`                                       | *::Integer*                                      | :heavy_check_mark:                               | Of those, the ones counted toward the threshold. |
| `exempted`                                       | *::Integer*                                      | :heavy_check_mark:                               | Of those, the ones exempted from the threshold.  |
| `marketplace`                                    | *::Integer*                                      | :heavy_check_mark:                               | Of those, the ones facilitated by a marketplace. |