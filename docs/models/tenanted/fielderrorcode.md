# FieldErrorCode

Machine-readable ``code`` returned for a single invalid request field.

## Example Usage

```ruby
require "kintsugi_sdk"

value = FieldErrorCode::MISSING
```


## Values

| Name            | Value           |
| --------------- | --------------- |
| `MISSING`       | missing         |
| `INVALID_TYPE`  | invalid_type    |
| `INVALID_VALUE` | invalid_value   |
| `OUT_OF_RANGE`  | out_of_range    |