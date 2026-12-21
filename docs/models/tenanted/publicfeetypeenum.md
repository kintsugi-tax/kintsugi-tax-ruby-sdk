# PublicFeeTypeEnum

Label for a filing's fees amount.

Null on the filing when the fee was recorded before the label existed.
Does not change the amount due.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicFeeTypeEnum::PENALTY
```


## Values

| Name       | Value      |
| ---------- | ---------- |
| `PENALTY`  | PENALTY    |
| `INTEREST` | INTEREST   |
| `OTHER`    | OTHER      |