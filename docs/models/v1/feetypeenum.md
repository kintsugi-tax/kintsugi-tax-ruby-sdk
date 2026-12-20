# FeeTypeEnum

Label for ``Filing.amount_fees`` — penalty vs interest vs other.

Nullable on the row: existing fees predate the label and stay blank until
Tax Ops classifies them. Does not change arithmetic.

## Example Usage

```ruby
require "kintsugi_sdk"

value = FeeTypeEnum::PENALTY
```


## Values

| Name       | Value      |
| ---------- | ---------- |
| `PENALTY`  | PENALTY    |
| `INTEREST` | INTEREST   |
| `OTHER`    | OTHER      |