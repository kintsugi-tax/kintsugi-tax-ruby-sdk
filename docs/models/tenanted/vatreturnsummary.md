# VatReturnSummary

Totals across the whole VAT return.


## Fields

| Field                                                 | Type                                                  | Required                                              | Description                                           | Example                                               |
| ----------------------------------------------------- | ----------------------------------------------------- | ----------------------------------------------------- | ----------------------------------------------------- | ----------------------------------------------------- |
| `total_output_vat`                                    | *::String*                                            | :heavy_check_mark:                                    | VAT charged on sales.                                 | 10.00                                                 |
| `total_input_vat`                                     | *::String*                                            | :heavy_check_mark:                                    | VAT recoverable on purchases.                         | 10.00                                                 |
| `net_vat_payable`                                     | *::String*                                            | :heavy_check_mark:                                    | Output VAT minus input VAT. Negative is a refund due. | 10.00                                                 |
| `total_sales_ex_vat`                                  | *::String*                                            | :heavy_check_mark:                                    | Sales excluding VAT.                                  | 10.00                                                 |
| `total_purchases_ex_vat`                              | *::String*                                            | :heavy_check_mark:                                    | Purchases excluding VAT.                              | 10.00                                                 |