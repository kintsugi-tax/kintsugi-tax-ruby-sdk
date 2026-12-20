# PublicCustomerAddressStatusEnum

Whether the customer's address has been validated.

An unverified or invalid address can resolve to the wrong jurisdiction, so
check this before treating tax on the customer as final.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicCustomerAddressStatusEnum::UNVERIFIED
```


## Values

| Name                 | Value                |
| -------------------- | -------------------- |
| `UNVERIFIED`         | UNVERIFIED           |
| `INVALID`            | INVALID              |
| `PARTIALLY_VERIFIED` | PARTIALLY_VERIFIED   |
| `VERIFIED`           | VERIFIED             |
| `UNVERIFIABLE`       | UNVERIFIABLE         |
| `BLANK`              | BLANK                |