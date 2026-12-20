# Transactions

## Overview

### Available Operations

* [list](#list) - Get transactions
* [create](#create) - Create transaction
* [archive_transaction_by_id_v1_transactions_archive_post](#archive_transaction_by_id_v1_transactions_archive_post) - Archive transaction by id
* [get_by_external_id](#get_by_external_id) - Get transaction by external id
* [get_by_filing_id](#get_by_filing_id) - Get transactions by filing id
* [create_credit_note](#create_credit_note) - Create credit note by transaction id
* [update_credit_note](#update_credit_note) - Update credit note by transaction id
* [get_by_id](#get_by_id) - Get transaction by id
* [update](#update) - Update transaction
* [set_transaction_tax_only_v1_transactions_transaction_id_tax_only_post](#set_transaction_tax_only_v1_transactions_transaction_id_tax_only_post) - Set transaction tax only

## list

The Get Transactions API retrieves a list of transactions with
    optional filtering, sorting, and pagination.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_transactions_v1_transactions_get" method="get" path="/v1/transactions" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetTransactionsV1TransactionsGetRequest.new(
  address_status_in: 'UNVERIFIED,INVALID,PARTIALLY_VERIFIED,VERIFIED,UNVERIFIABLE',
  order_by: 'date,state,customer_name,status',
  connection_id_in: 'conn_abc123,conn_def456',
  x_organization_id: 'org_12345'
)
res = s.transactions.list(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                  | Type                                                                                                                       | Required                                                                                                                   | Description                                                                                                                |
| -------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                  | [Models::Ops::GetTransactionsV1TransactionsGetRequest](../../models/operations/gettransactionsv1transactionsgetrequest.md) | :heavy_check_mark:                                                                                                         | The request object to use for the request.                                                                                 |

### Response

**[T.nilable(Models::V1::PageTransactionRead)](../../models/operations/pagetransactionread.md)**

### Errors

| Error Type                                                         | Status Code                                                        | Content Type                                                       |
| ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ |
| Models::V1::ErrorResponse                                          | 401, 404                                                           | application/json                                                   |
| Models::V1::BackendSrcTransactionsResponsesValidationErrorResponse | 422                                                                | application/json                                                   |
| Models::V1::ErrorResponse                                          | 500                                                                | application/json                                                   |
| Errors::APIError                                                   | 4XX, 5XX                                                           | \*/\*                                                              |

## create

Create a transaction. Set `marketplace: true` for reseller or marketplace orders where tax was remitted externally; gross sales still count toward nexus, but tax liability is excluded.

### Example Usage: connection_mismatch

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="connection_mismatch" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: duplicate_external_id

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="duplicate_external_id" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: invalid_address

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="invalid_address" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: invalid_date_format

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="invalid_date_format" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: invalid_enum_value

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="invalid_enum_value" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: missing_org_id

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="missing_org_id" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: missing_product_external_id

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="missing_product_external_id" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```
### Example Usage: missing_required_field

<!-- UsageSnippet language="ruby" operationID="create_transaction_v1_transactions_post" method="post" path="/v1/transactions" example="missing_required_field" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::CreateTransactionV1TransactionsPostRequest.new(
  x_organization_id: 'org_12345',
  transaction_public_request: Models::V1::TransactionPublicRequest.new(
    organization_id: '<id>',
    external_id: '<id>',
    date: DateTime.iso8601('2025-11-05T23:48:53.053Z'),
    addresses: [],
    transaction_items: [],
    customer: Models::V1::CustomerBaseBase.new(
      organization_id: '<id>',
      is_test_data: false
    ),
    transaction_type_enum: Models::V1::TransactionTypeEnum::TAX_REFUND
  )
)
res = s.transactions.create(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::CreateTransactionV1TransactionsPostRequest](../../models/operations/createtransactionv1transactionspostrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |

### Response

**[T.nilable(Models::V1::TransactionRead)](../../models/operations/transactionread.md)**

### Errors

| Error Type                                                         | Status Code                                                        | Content Type                                                       |
| ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ |
| Models::V1::ErrorResponse                                          | 400, 401                                                           | application/json                                                   |
| Models::V1::BackendSrcTransactionsResponsesValidationErrorResponse | 422                                                                | application/json                                                   |
| Models::V1::ErrorResponse                                          | 500                                                                | application/json                                                   |
| Errors::APIError                                                   | 4XX, 5XX                                                           | \*/\*                                                              |

## archive_transaction_by_id_v1_transactions_archive_post

Archive transactions by transaction id

### Example Usage

<!-- UsageSnippet language="ruby" operationID="archive_transaction_by_id_v1_transactions_archive_post" method="post" path="/v1/transactions/archive" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::ArchiveTransactionByIdV1TransactionsArchivePostRequest.new(
  transaction_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.transactions.archive_transaction_by_id_v1_transactions_archive_post(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                | Type                                                                                                                                                     | Required                                                                                                                                                 | Description                                                                                                                                              |
| -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                | [Models::Ops::ArchiveTransactionByIdV1TransactionsArchivePostRequest](../../models/operations/archivetransactionbyidv1transactionsarchivepostrequest.md) | :heavy_check_mark:                                                                                                                                       | The request object to use for the request.                                                                                                               |

### Response

**[T.nilable(::Object)](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_by_external_id

Retrieves a specific transaction based on its external ID.
    This allows users to fetch transaction details using an identifier from an external system.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getTransactionByExternalId" method="get" path="/v1/transactions/external/{external_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetTransactionByExternalIdRequest.new(
  external_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.transactions.get_by_external_id(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                      | Type                                                                                                           | Required                                                                                                       | Description                                                                                                    |
| -------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                      | [Models::Ops::GetTransactionByExternalIdRequest](../../models/operations/gettransactionbyexternalidrequest.md) | :heavy_check_mark:                                                                                             | The request object to use for the request.                                                                     |

### Response

**[T.nilable(Models::V1::TransactionRead)](../../models/operations/transactionread.md)**

### Errors

| Error Type                                                         | Status Code                                                        | Content Type                                                       |
| ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ |
| Models::V1::ErrorResponse                                          | 401, 404                                                           | application/json                                                   |
| Models::V1::BackendSrcTransactionsResponsesValidationErrorResponse | 422                                                                | application/json                                                   |
| Models::V1::ErrorResponse                                          | 500                                                                | application/json                                                   |
| Errors::APIError                                                   | 4XX, 5XX                                                           | \*/\*                                                              |

## get_by_filing_id

Retrieve transactions by filing ID.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getTransactionsByFiling" method="get" path="/v1/transactions/filings/{filing_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetTransactionsByFilingRequest.new(
  filing_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.transactions.get_by_filing_id(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                | Type                                                                                                     | Required                                                                                                 | Description                                                                                              |
| -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                | [Models::Ops::GetTransactionsByFilingRequest](../../models/operations/gettransactionsbyfilingrequest.md) | :heavy_check_mark:                                                                                       | The request object to use for the request.                                                               |

### Response

**[T.nilable(T::Array[Models::V1::TransactionRead])](../../models/operations/.md)**

### Errors

| Error Type                                                         | Status Code                                                        | Content Type                                                       |
| ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ |
| Models::V1::ErrorResponse                                          | 401                                                                | application/json                                                   |
| Models::V1::BackendSrcTransactionsResponsesValidationErrorResponse | 422                                                                | application/json                                                   |
| Models::V1::ErrorResponse                                          | 500                                                                | application/json                                                   |
| Errors::APIError                                                   | 4XX, 5XX                                                           | \*/\*                                                              |

## create_credit_note

Create a new credit note for a specific transaction. Idempotent on ``(organization_id, connection_id, source, external_id)`` for the same parent: a re-POST returns ``200`` with the stored credit note unchanged. The same external id against a different parent still conflicts. Use PUT to update fields.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="POST_create_credit_note_by_transaction_id" method="post" path="/v1/transactions/{original_transaction_id}/credit_notes" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::POSTCreateCreditNoteByTransactionIdRequest.new(
  original_transaction_id: '<id>',
  x_organization_id: 'org_12345',
  credit_note_create: Models::V1::CreditNoteCreate.new(
    external_id: 'CN-12345',
    date: DateTime.iso8601('2024-10-27T14:30:00Z'),
    status: Models::V1::Status::PENDING,
    description: 'Refund for damaged product',
    total_amount: 50.0,
    currency_enum: Models::V1::CurrencyEnum::USD,
    transaction_items: [
      Models::V1::CreditNoteItemCreateUpdate.new(
        external_id: 'ITEM-1',
        date: DateTime.iso8601('2024-10-27T14:30:00Z'),
        external_product_id: 'PROD-ABC',
        quantity: 1.0,
        amount: 50.0
      ),
    ]
  )
)
res = s.transactions.create_credit_note(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::POSTCreateCreditNoteByTransactionIdRequest](../../models/operations/postcreatecreditnotebytransactionidrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |

### Response

**[T.nilable(Models::V1::TransactionRead)](../../models/operations/transactionread.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_credit_note

Update an existing credit note for a specific transaction.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="PUT_update_credit_note_by_transaction_id" method="put" path="/v1/transactions/{original_transaction_id}/credit_notes/{credit_note_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::PUTUpdateCreditNoteByTransactionIdRequest.new(
  original_transaction_id: '<id>',
  credit_note_id: '<id>',
  x_organization_id: 'org_12345',
  credit_note_create: Models::V1::CreditNoteCreate.new(
    external_id: '<id>',
    date: DateTime.iso8601('2024-07-24T11:01:44.924Z'),
    status: Models::V1::Status::CANCELLED,
    total_amount: '<value>',
    currency_enum: Models::V1::CurrencyEnum::THB,
    transaction_items: [
      Models::V1::CreditNoteItemCreateUpdate.new(
        external_id: '<id>',
        date: DateTime.iso8601('2024-02-06T16:27:32.852Z'),
        external_product_id: '<id>',
        quantity: '<value>',
        amount: 1119.16
      ),
    ]
  )
)
res = s.transactions.update_credit_note(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                      | Type                                                                                                                           | Required                                                                                                                       | Description                                                                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                      | [Models::Ops::PUTUpdateCreditNoteByTransactionIdRequest](../../models/operations/putupdatecreditnotebytransactionidrequest.md) | :heavy_check_mark:                                                                                                             | The request object to use for the request.                                                                                     |

### Response

**[T.nilable(::Object)](../../models/operations/.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_by_id

The Get Transaction By Id API retrieves detailed information
    about a specific transaction by providing its unique transaction ID.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_transaction_by_id_v1_transactions__transaction_id__get" method="get" path="/v1/transactions/{transaction_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::GetTransactionByIdV1TransactionsTransactionIdGetRequest.new(
  transaction_id: '<id>',
  x_organization_id: 'org_12345'
)
res = s.transactions.get_by_id(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                  | Type                                                                                                                                                       | Required                                                                                                                                                   | Description                                                                                                                                                |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                  | [Models::Ops::GetTransactionByIdV1TransactionsTransactionIdGetRequest](../../models/operations/gettransactionbyidv1transactionstransactionidgetrequest.md) | :heavy_check_mark:                                                                                                                                         | The request object to use for the request.                                                                                                                 |

### Response

**[T.nilable(Models::V1::TransactionRead)](../../models/operations/transactionread.md)**

### Errors

| Error Type                                                         | Status Code                                                        | Content Type                                                       |
| ------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------ |
| Models::V1::ErrorResponse                                          | 401, 404                                                           | application/json                                                   |
| Models::V1::BackendSrcTransactionsResponsesValidationErrorResponse | 422                                                                | application/json                                                   |
| Models::V1::ErrorResponse                                          | 500                                                                | application/json                                                   |
| Errors::APIError                                                   | 4XX, 5XX                                                           | \*/\*                                                              |

## update

Update a specific transaction by its ID.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_transaction_v1_transactions__transaction_id__put" method="put" path="/v1/transactions/{transaction_id}" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::UpdateTransactionV1TransactionsTransactionIdPutRequest.new(
  transaction_id: '<id>',
  x_organization_id: 'org_12345',
  transaction_update: Models::V1::TransactionUpdate.new(
    organization_id: 'orgn_argaLQwMy2fJc',
    external_id: 'EXT12345',
    date: DateTime.iso8601('2025-04-02T17:36:59.814Z'),
    addresses: [
      Models::V1::TransactionAddressBuilder.new(
        address_type: Models::V1::AddressType::BILL_TO
      ),
    ],
    transaction_items: [
      Models::V1::TransactionItemCreateUpdate.new(
        organization_id: 'orgn_argaLQwMy2fJc',
        date: DateTime.iso8601('2025-04-02T17:36:59.814Z'),
        external_product_id: '1186DUMMYITEM'
      ),
    ],
    customer_update: Models::V1::CustomerUpdate.new
  )
)
res = s.transactions.update(request: req)

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                | Type                                                                                                                                                     | Required                                                                                                                                                 | Description                                                                                                                                              |
| -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                | [Models::Ops::UpdateTransactionV1TransactionsTransactionIdPutRequest](../../models/operations/updatetransactionv1transactionstransactionidputrequest.md) | :heavy_check_mark:                                                                                                                                       | The request object to use for the request.                                                                                                               |

### Response

**[T.nilable(Models::V1::TransactionRead)](../../models/operations/transactionread.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## set_transaction_tax_only_v1_transactions_transaction_id_tax_only_post

Mark or unmark a transaction as tax-only. SALE becomes TAX_COLLECTION; credit notes become TAX_REFUND. Unmark restores SALE or re-derives FULL/PARTIAL credit note. Only the type is changed; amounts are preserved.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="set_transaction_tax_only_v1_transactions__transaction_id__tax_only_post" method="post" path="/v1/transactions/{transaction_id}/tax_only" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new(
  api_key_header: '<YOUR_API_KEY_HERE>'
)

req = Models::Ops::SetTransactionTaxOnlyV1TransactionsTransactionIdTaxOnlyPostRequest.new(
  transaction_id: '<id>',
  x_organization_id: 'org_12345',
  tax_only_update: Models::V1::TaxOnlyUpdate.new(
    tax_only: false
  )
)
res = s.transactions.set_transaction_tax_only_v1_transactions_transaction_id_tax_only_post(request: req)


```

### Parameters

| Parameter                                                                                                                                                                        | Type                                                                                                                                                                             | Required                                                                                                                                                                         | Description                                                                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                        | [Models::Ops::SetTransactionTaxOnlyV1TransactionsTransactionIdTaxOnlyPostRequest](../../models/operations/settransactiontaxonlyv1transactionstransactionidtaxonlypostrequest.md) | :heavy_check_mark:                                                                                                                                                               | The request object to use for the request.                                                                                                                                       |

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::V1::HTTPValidationError | 422                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |