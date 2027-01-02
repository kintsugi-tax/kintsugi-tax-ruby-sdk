# Tenanted.Transactions

## Overview

### Available Operations

* [create_transaction_transactions_post](#create_transaction_transactions_post) - Create a transaction
* [list_transactions_transactions_get](#list_transactions_transactions_get) - List transactions
* [archive_transaction_transactions_archive_post](#archive_transaction_transactions_archive_post) - Archive a transaction
* [list_transactions_by_filing_transactions_filings_filing_id_get](#list_transactions_by_filing_transactions_filings_filing_id_get) - List a filing's transactions
* [get_transaction_transactions_transaction_id_get](#get_transaction_transactions_transaction_id_get) - Get a transaction by id
* [update_transaction_transactions_transaction_id_put](#update_transaction_transactions_transaction_id_put) - Update a transaction
* [update_credit_note_transactions_transaction_id_patch](#update_credit_note_transactions_transaction_id_patch) - Update a credit note
* [get_related_transactions_transactions_transaction_id_related_get](#get_related_transactions_transactions_transaction_id_related_get) - List related transactions
* [set_transaction_tax_only_transactions_transaction_id_tax_only_patch](#set_transaction_tax_only_transactions_transaction_id_tax_only_patch) - Mark or unmark a transaction as tax-only

## create_transaction_transactions_post

Create a transaction for the resolved organization. Accepted rather than created: tax is calculated asynchronously, so `totalTaxAmountCalculated` and the per-line `taxItems` populate shortly after this returns. `GET /transactions/{id}` can answer `404` for a short time after this returns. Once the transaction can be read, tax may still be calculating (`processingStatus` `QUEUED`); poll for the amounts rather than treating that first `404` as failure.

Set `type` to `FULL_CREDIT_NOTE` or `PARTIAL_CREDIT_NOTE` and send `originalTransactionId` to reverse a pending, committed, or partially refunded sale. The credit note inherits the original transaction's customer, addresses and source; send the line items to credit in `items`, each carrying the `externalId` of the original line. Reversing a transaction you do not own answers `404`, identical to a transaction that does not exist. Re-POSTing the same credit-note external id against the same parent returns the stored credit note (same as a successful create) rather than a conflict. The same external id against a different parent still conflicts. A credit note whose parent sale is locked by another request answers `503` with `Retry-After`; retry rather than treating it as a permanent failure.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="create_transaction_transactions_post" method="post" path="/transactions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::CreateTransactionTransactionsPostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  transaction_create: Models::Tenanted::TransactionCreate.new(
    external_id: 'order-1001',
    date: DateTime.iso8601('2024-12-22T11:21:40.154Z'),
    original_transaction_id: 'tran_12345',
    public_currency_enum: Models::Tenanted::PublicCurrencyEnum::USD,
    total_amount: '10.00',
    addresses: [
      Models::Tenanted::TransactionAddressWrite.new(
        public_address_type_enum: Models::Tenanted::PublicAddressTypeEnum::BILL_TO,
        country_code: 'US'
      ),
    ],
    items: [
      Models::Tenanted::TransactionItemWrite.new(
        external_product_id: 'SKU-ABC',
        date: DateTime.iso8601('2026-03-12T16:10:04.531Z'),
        quantity: '3',
        amount: '10.00',
        tax_amount_imported: '10.00',
        taxable_amount: '10.00'
      ),
    ],
    source: Models::Tenanted::TransactionCreateSource::API
  )
)
res = s.tenanted.transactions.create_transaction_transactions_post(request: req, security: Models::Ops::CreateTransactionTransactionsPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                    | Type                                                                                                                         | Required                                                                                                                     | Description                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                    | [Models::Ops::CreateTransactionTransactionsPostRequest](../../models/operations/createtransactiontransactionspostrequest.md) | :heavy_check_mark:                                                                                                           | The request object to use for the request.                                                                                   |
| `security`                                                                                                                   | [Models::Ops::CreateTransactionTransactionsPostSecurity](../../models/ops/createtransactiontransactionspostsecurity.md)      | :heavy_check_mark:                                                                                                           | The security requirements to use for the request.                                                                            |

### Response

**[T.nilable(Models::Ops::CreateTransactionTransactionsPostResponse)](../../models/operations/createtransactiontransactionspostresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_transactions_transactions_get

List transactions, keyset-paginated. Covers every organization your credential owns; send an `Organization-Id`, `Connection-Id` or `Entity-Id` selector to narrow to one. Archived and duplicate transactions are never returned. Filter with the query params (`countryCode`, `stateCode`, `dateFrom`, `collectedTax`, `includeRefunds`, `customerId`, and the existing list filters) and sort with `sort` / `order` (default `date` descending, so newest first). A cursor is only valid for the sort, the filters AND the organization scope it was issued under, including any selector header: change any of them and start again from the first page.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_transactions_transactions_get" method="get" path="/transactions" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListTransactionsTransactionsGetRequest.new(
  status: 'COMMITTED,PENDING',
  refund_status: 'FULLY_REFUNDED,PARTIALLY_REFUNDED',
  source: 'SHOPIFY,API',
  type: 'SALE,CREDIT_NOTE',
  address_status: 'VERIFIED,UNVERIFIED',
  country: 'US,CA',
  state: 'CA,NY',
  customer_id: 'cust_2mNpQr7Ls8f3k',
  exempt: 'FULLY_EXEMPT,PARTIALLY_EXEMPT',
  processing_status: 'PROCESSED,QUEUED',
  country_code: 'US',
  state_code: 'CA',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.transactions.list_transactions_transactions_get(request: req, security: Models::Ops::ListTransactionsTransactionsGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                | Type                                                                                                                     | Required                                                                                                                 | Description                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                | [Models::Ops::ListTransactionsTransactionsGetRequest](../../models/operations/listtransactionstransactionsgetrequest.md) | :heavy_check_mark:                                                                                                       | The request object to use for the request.                                                                               |
| `security`                                                                                                               | [Models::Ops::ListTransactionsTransactionsGetSecurity](../../models/ops/listtransactionstransactionsgetsecurity.md)      | :heavy_check_mark:                                                                                                       | The security requirements to use for the request.                                                                        |

### Response

**[T.nilable(Models::Tenanted::TransactionPage)](../../models/operations/transactionpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## archive_transaction_transactions_archive_post

Archive a transaction for the resolved organization. One-way: an archived transaction is excluded from every read on this API and cannot be restored, and its sales stop counting toward nexus. Archiving a transaction you do not own answers `404`, identical to one that does not exist; a locked or already-filed transaction answers `409`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="archive_transaction_transactions_archive_post" method="post" path="/transactions/archive" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ArchiveTransactionTransactionsArchivePostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  transaction_archive_request: Models::Tenanted::TransactionArchiveRequest.new(
    transaction_id: 'tran_12345'
  )
)
res = s.tenanted.transactions.archive_transaction_transactions_archive_post(request: req, security: Models::Ops::ArchiveTransactionTransactionsArchivePostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                    | Type                                                                                                                                         | Required                                                                                                                                     | Description                                                                                                                                  |
| -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                    | [Models::Ops::ArchiveTransactionTransactionsArchivePostRequest](../../models/operations/archivetransactiontransactionsarchivepostrequest.md) | :heavy_check_mark:                                                                                                                           | The request object to use for the request.                                                                                                   |
| `security`                                                                                                                                   | [Models::Ops::ArchiveTransactionTransactionsArchivePostSecurity](../../models/ops/archivetransactiontransactionsarchivepostsecurity.md)      | :heavy_check_mark:                                                                                                                           | The security requirements to use for the request.                                                                                            |

### Response

**[T.nilable(Models::Tenanted::TransactionArchiveResult)](../../models/operations/transactionarchiveresult.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## list_transactions_by_filing_transactions_filings_filing_id_get

List the transactions assigned to a filing, keyset-paginated the same way as `GET /transactions`. Covers every organization your credential owns. A filing id you do not own, or that does not exist, reads as an empty page rather than `404`, matching an owned filing with no transactions.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_transactions_by_filing_transactions_filings__filing_id__get" method="get" path="/transactions/filings/{filing_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListTransactionsByFilingTransactionsFilingsFilingIdGetRequest.new(
  filing_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.transactions.list_transactions_by_filing_transactions_filings_filing_id_get(request: req, security: Models::Ops::ListTransactionsByFilingTransactionsFilingsFilingIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                              | Type                                                                                                                                                                   | Required                                                                                                                                                               | Description                                                                                                                                                            |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                              | [Models::Ops::ListTransactionsByFilingTransactionsFilingsFilingIdGetRequest](../../models/operations/listtransactionsbyfilingtransactionsfilingsfilingidgetrequest.md) | :heavy_check_mark:                                                                                                                                                     | The request object to use for the request.                                                                                                                             |
| `security`                                                                                                                                                             | [Models::Ops::ListTransactionsByFilingTransactionsFilingsFilingIdGetSecurity](../../models/ops/listtransactionsbyfilingtransactionsfilingsfilingidgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                     | The security requirements to use for the request.                                                                                                                      |

### Response

**[T.nilable(Models::Tenanted::TransactionPage)](../../models/operations/transactionpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_transaction_transactions_transaction_id_get

Fetch a single transaction by id. Searched across every organization your credential owns, so no selector is needed for a known id.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_transaction_transactions__transaction_id__get" method="get" path="/transactions/{transaction_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetTransactionTransactionsTransactionIdGetRequest.new(
  transaction_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.transactions.get_transaction_transactions_transaction_id_get(request: req, security: Models::Ops::GetTransactionTransactionsTransactionIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                      | Type                                                                                                                                           | Required                                                                                                                                       | Description                                                                                                                                    |
| ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                      | [Models::Ops::GetTransactionTransactionsTransactionIdGetRequest](../../models/operations/gettransactiontransactionstransactionidgetrequest.md) | :heavy_check_mark:                                                                                                                             | The request object to use for the request.                                                                                                     |
| `security`                                                                                                                                     | [Models::Ops::GetTransactionTransactionsTransactionIdGetSecurity](../../models/ops/gettransactiontransactionstransactionidgetsecurity.md)      | :heavy_check_mark:                                                                                                                             | The security requirements to use for the request.                                                                                              |

### Response

**[T.nilable(Models::Tenanted::Transaction)](../../models/operations/transaction.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_transaction_transactions_transaction_id_put

Replace a transaction's fields. The scalar fields (`date`, `totalAmount`, `description`, `currency`, `source`, `marketplace`) and the customer are overwritten with what you send. Line items are replaced: an item is matched to a stored one by `externalId`, a new `externalId` is added, and a stored line whose `externalId` you do not send is removed. Addresses are replaced per `type`: send a `SHIP_TO` to replace the ship-to, a `BILL_TO` to replace the bill-to; a type you omit is left as it was. The transaction's `type` is preserved and cannot be changed here.

Tax is recalculated asynchronously, so `totalTaxAmountCalculated` and the per-line `taxItems` repopulate shortly after this returns.

Updating a transaction you do not own answers `404`, identical to one that does not exist. A locked or already-filed transaction answers `409`.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_transaction_transactions__transaction_id__put" method="put" path="/transactions/{transaction_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdateTransactionTransactionsTransactionIdPutRequest.new(
  transaction_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  transaction_update: Models::Tenanted::TransactionUpdate.new(
    external_id: 'order-1001',
    date: DateTime.iso8601('2026-08-15T14:42:56.895Z'),
    public_currency_enum: Models::Tenanted::PublicCurrencyEnum::USD,
    total_amount: '10.00',
    addresses: [
      Models::Tenanted::TransactionAddressWrite.new(
        public_address_type_enum: Models::Tenanted::PublicAddressTypeEnum::BILL_FROM,
        country_code: 'US'
      ),
    ],
    items: [
      Models::Tenanted::TransactionItemWrite.new(
        external_product_id: 'SKU-ABC',
        date: DateTime.iso8601('2024-08-17T22:51:53.949Z'),
        quantity: '3',
        amount: '10.00',
        tax_amount_imported: '10.00',
        taxable_amount: '10.00'
      ),
    ],
    source: Models::Tenanted::TransactionUpdateSource::API,
    requires_exemption: Models::Tenanted::ExemptionSpec.new(
      public_exemption_type_enum: Models::Tenanted::PublicExemptionTypeEnum::REVERSE_CHARGE,
      jurisdiction_use_percent: '25.00',
      start_date: Date.parse('2026-01-01'),
      end_date: Date.parse('2026-12-31'),
      country_code: 'US',
      jurisdiction: 'CA',
      fein: '12-3456789',
      sales_tax_id: 'ST-98765'
    )
  )
)
res = s.tenanted.transactions.update_transaction_transactions_transaction_id_put(request: req, security: Models::Ops::UpdateTransactionTransactionsTransactionIdPutSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                            | Type                                                                                                                                                 | Required                                                                                                                                             | Description                                                                                                                                          |
| ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                            | [Models::Ops::UpdateTransactionTransactionsTransactionIdPutRequest](../../models/operations/updatetransactiontransactionstransactionidputrequest.md) | :heavy_check_mark:                                                                                                                                   | The request object to use for the request.                                                                                                           |
| `security`                                                                                                                                           | [Models::Ops::UpdateTransactionTransactionsTransactionIdPutSecurity](../../models/ops/updatetransactiontransactionstransactionidputsecurity.md)      | :heavy_check_mark:                                                                                                                                   | The security requirements to use for the request.                                                                                                    |

### Response

**[T.nilable(Models::Tenanted::Transaction)](../../models/operations/transaction.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## update_credit_note_transactions_transaction_id_patch

Update an existing credit note (a transaction whose `type` is `FULL_CREDIT_NOTE` or `PARTIAL_CREDIT_NOTE`). A true partial update: every field (`externalId`, `date`, `totalAmount`, `currency`, `description`, `marketplace`, `status` and `items`) is optional, and one you omit keeps the credit note's current stored value rather than being reset to a default. `null` is not accepted on any field and answers `422`. A sent `items` list replaces every stored line: a stored line you leave out is removed, and a line you send is written as sent. An empty `items` list answers `400`; a credit note needs at least one line. Send `status` as `CANCELLED` to reverse the credit note without deleting it; omitted, it stays whatever it already is (it does NOT default to `COMMITTED`). Calling this on a transaction that is not a credit note answers `400`; on one already `CANCELLED` also answers `400`. A locked or already-filed credit note answers `409`. Updating a credit note you do not own answers `404`, identical to one that does not exist. A parent sale locked by another request answers `503` with `Retry-After`. `PUT /transactions/{transactionId}` amends an ordinary transaction; it does not accept a credit note.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="update_credit_note_transactions__transaction_id__patch" method="patch" path="/transactions/{transaction_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::UpdateCreditNoteTransactionsTransactionIdPatchRequest.new(
  transaction_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  transaction_credit_note_update: Models::Tenanted::TransactionCreditNoteUpdate.new(
    external_id: 'cn-1',
    public_currency_enum: Models::Tenanted::PublicCurrencyEnum::USD,
    total_amount: '10.00',
    items: [
      Models::Tenanted::TransactionItemWrite.new(
        external_product_id: 'SKU-ABC',
        date: DateTime.iso8601('2026-11-26T08:13:27.588Z'),
        quantity: '3',
        amount: '10.00',
        tax_amount_imported: '10.00',
        taxable_amount: '10.00'
      ),
    ]
  )
)
res = s.tenanted.transactions.update_credit_note_transactions_transaction_id_patch(request: req, security: Models::Ops::UpdateCreditNoteTransactionsTransactionIdPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                              | Type                                                                                                                                                   | Required                                                                                                                                               | Description                                                                                                                                            |
| ------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                              | [Models::Ops::UpdateCreditNoteTransactionsTransactionIdPatchRequest](../../models/operations/updatecreditnotetransactionstransactionidpatchrequest.md) | :heavy_check_mark:                                                                                                                                     | The request object to use for the request.                                                                                                             |
| `security`                                                                                                                                             | [Models::Ops::UpdateCreditNoteTransactionsTransactionIdPatchSecurity](../../models/ops/updatecreditnotetransactionstransactionidpatchsecurity.md)      | :heavy_check_mark:                                                                                                                                     | The security requirements to use for the request.                                                                                                      |

### Response

**[T.nilable(Models::Ops::UpdateCreditNoteTransactionsTransactionIdPatchResponse)](../../models/operations/updatecreditnotetransactionstransactionidpatchresponse.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_related_transactions_transactions_transaction_id_related_get

List the transactions related to one: the credit notes that reverse a sale, or the original sale a credit note reverses. Searched across every organization your credential owns, so no selector is needed for a known id. A transaction you do not own answers `404`, identical to one that does not exist.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_related_transactions_transactions__transaction_id__related_get" method="get" path="/transactions/{transaction_id}/related" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetRelatedTransactionsTransactionsTransactionIdRelatedGetRequest.new(
  transaction_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.transactions.get_related_transactions_transactions_transaction_id_related_get(request: req, security: Models::Ops::GetRelatedTransactionsTransactionsTransactionIdRelatedGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                    | Type                                                                                                                                                                         | Required                                                                                                                                                                     | Description                                                                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                                                    | [Models::Ops::GetRelatedTransactionsTransactionsTransactionIdRelatedGetRequest](../../models/operations/getrelatedtransactionstransactionstransactionidrelatedgetrequest.md) | :heavy_check_mark:                                                                                                                                                           | The request object to use for the request.                                                                                                                                   |
| `security`                                                                                                                                                                   | [Models::Ops::GetRelatedTransactionsTransactionsTransactionIdRelatedGetSecurity](../../models/ops/getrelatedtransactionstransactionstransactionidrelatedgetsecurity.md)      | :heavy_check_mark:                                                                                                                                                           | The security requirements to use for the request.                                                                                                                            |

### Response

**[T.nilable(Models::Tenanted::RelatedTransactions)](../../models/operations/relatedtransactions.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## set_transaction_tax_only_transactions_transaction_id_tax_only_patch

Reclassify a transaction as tax-only, or restore it. Set `taxOnly` to `true` to mark it: a `SALE` becomes `TAX_COLLECTION` and a credit note becomes `TAX_REFUND`. Set it to `false` to unmark: a `TAX_COLLECTION` restores to `SALE`, and a `TAX_REFUND` re-derives `FULL_CREDIT_NOTE` or `PARTIAL_CREDIT_NOTE` from the amounts. Only `type` changes; every amount is preserved. Marking a type that is already tax-only, or unmarking one that is not, is a no-op that returns the transaction unchanged. A type this cannot apply to, or a locked or already-filed transaction, answers `409`. Updating a transaction you do not own answers `404`, identical to one that does not exist.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="set_transaction_tax_only_transactions__transaction_id__tax_only_patch" method="patch" path="/transactions/{transaction_id}/tax-only" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::SetTransactionTaxOnlyTransactionsTransactionIdTaxOnlyPatchRequest.new(
  transaction_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  transaction_tax_only_update: Models::Tenanted::TransactionTaxOnlyUpdate.new(
    tax_only: true
  )
)
res = s.tenanted.transactions.set_transaction_tax_only_transactions_transaction_id_tax_only_patch(request: req, security: Models::Ops::SetTransactionTaxOnlyTransactionsTransactionIdTaxOnlyPatchSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                      | Type                                                                                                                                                                           | Required                                                                                                                                                                       | Description                                                                                                                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                                                                      | [Models::Ops::SetTransactionTaxOnlyTransactionsTransactionIdTaxOnlyPatchRequest](../../models/operations/settransactiontaxonlytransactionstransactionidtaxonlypatchrequest.md) | :heavy_check_mark:                                                                                                                                                             | The request object to use for the request.                                                                                                                                     |
| `security`                                                                                                                                                                     | [Models::Ops::SetTransactionTaxOnlyTransactionsTransactionIdTaxOnlyPatchSecurity](../../models/ops/settransactiontaxonlytransactionstransactionidtaxonlypatchsecurity.md)      | :heavy_check_mark:                                                                                                                                                             | The security requirements to use for the request.                                                                                                                              |

### Response

**[T.nilable(Models::Tenanted::Transaction)](../../models/operations/transaction.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |