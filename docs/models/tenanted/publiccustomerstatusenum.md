# PublicCustomerStatusEnum

Whether the customer record is in use or retired.

``ARCHIVED`` customers are excluded from active workflows; filter or branch
on this when syncing customer lists.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicCustomerStatusEnum::ACTIVE
```


## Values

| Name       | Value      |
| ---------- | ---------- |
| `ACTIVE`   | ACTIVE     |
| `ARCHIVED` | ARCHIVED   |