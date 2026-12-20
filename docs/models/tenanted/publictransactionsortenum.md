# PublicTransactionSortEnum

Sort keys for ``GET /transactions``. Defaults to ``date`` (newest first).

``totalAmount`` sorts numerically; ``status`` and ``country`` are categorical.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicTransactionSortEnum::DATE
```


## Values

| Name           | Value          |
| -------------- | -------------- |
| `DATE`         | date           |
| `TOTAL_AMOUNT` | totalAmount    |
| `STATUS`       | status         |
| `COUNTRY`      | country        |