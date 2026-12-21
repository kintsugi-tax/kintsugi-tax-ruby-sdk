# PublicUserRoleEnum

Permission tier for an organization member.

``OWNER`` and ``ADMIN`` can manage settings and users; ``MEMBER`` has
read-focused access. Ignore unrecognized values.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicUserRoleEnum::OWNER
```


## Values

| Name     | Value    |
| -------- | -------- |
| `OWNER`  | OWNER    |
| `ADMIN`  | ADMIN    |
| `MEMBER` | MEMBER   |