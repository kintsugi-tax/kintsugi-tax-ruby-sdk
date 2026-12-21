# PublicExemptionRequestStatusEnum

Progress of a certificate-collection request sent to a customer.

Poll until ``COMPLETED`` or ``REJECTED``. ``PARTIALLY_COMPLETED`` means some
jurisdictions still need certificates.

## Example Usage

```ruby
require "kintsugi_sdk"

value = PublicExemptionRequestStatusEnum::SENT
```


## Values

| Name                  | Value                 |
| --------------------- | --------------------- |
| `SENT`                | SENT                  |
| `IN_REVIEW`           | IN_REVIEW             |
| `PARTIALLY_COMPLETED` | PARTIALLY_COMPLETED   |
| `COMPLETED`           | COMPLETED             |
| `REJECTED`            | REJECTED              |
| `CANCELLED`           | CANCELLED             |