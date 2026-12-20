# PublicNetsuiteSyncModeEnum

Which NetSuite transaction types a connection syncs.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicNetsuiteSyncModeEnum::INVOICE_ONLY
```


## Values

| Name                      | Value                     |
| ------------------------- | ------------------------- |
| `INVOICE_ONLY`            | INVOICE_ONLY              |
| `SALES_ORDER_ONLY`        | SALES_ORDER_ONLY          |
| `SALES_ORDER_AND_INVOICE` | SALES_ORDER_AND_INVOICE   |
| `CASH_SALE_ONLY`          | CASH_SALE_ONLY            |
| `INVOICE_AND_CASH_SALE`   | INVOICE_AND_CASH_SALE     |
| `ALL`                     | ALL                       |