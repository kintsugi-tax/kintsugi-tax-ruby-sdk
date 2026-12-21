# CaMayPrepayment

Display-only CDTFA Option 2 amount for a CA May quarterly prepayment filing.


## Fields

| Field                                                          | Type                                                           | Required                                                       | Description                                                    | Example                                                        |
| -------------------------------------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------- |
| `base_tax_liability`                                           | *::String*                                                     | :heavy_check_mark:                                             | The filing's stored May total tax liability (100%).            | 10.00                                                          |
| `prepayment_amount`                                            | *::String*                                                     | :heavy_check_mark:                                             | CDTFA Option 2 prepayment: baseTaxLiability x 1.35.            | 10.00                                                          |
| `note`                                                         | *::String*                                                     | :heavy_check_mark:                                             | Explanatory note that the amount is 135% of May tax liability. |                                                                |