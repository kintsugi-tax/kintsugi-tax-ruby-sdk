# Tenanted.Imports

## Overview

### Available Operations

* [get_import_template_imports_template_get](#get_import_template_imports_template_get) - Download a CSV import template
* [validate_import_imports_validate_post](#validate_import_imports_validate_post) - Validate a CSV file
* [get_import_imports_import_id_get](#get_import_imports_import_id_get) - Get an import by id
* [get_import_error_file_imports_import_id_error_file_get](#get_import_error_file_imports_import_id_error_file_get) - Get a download link for an import's error artifact
* [ingest_import_imports_import_id_ingest_post](#ingest_import_imports_import_id_ingest_post) - Import the validated rows

## get_import_template_imports_template_get

Download the standard import template with the source column pre-filled.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_import_template_imports_template_get" method="get" path="/imports/template" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetImportTemplateImportsTemplateGetRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.imports.get_import_template_imports_template_get(request: req, security: Models::Ops::GetImportTemplateImportsTemplateGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))


```

### Parameters

| Parameter                                                                                                                        | Type                                                                                                                             | Required                                                                                                                         | Description                                                                                                                      |
| -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                        | [Models::Ops::GetImportTemplateImportsTemplateGetRequest](../../models/operations/getimporttemplateimportstemplategetrequest.md) | :heavy_check_mark:                                                                                                               | The request object to use for the request.                                                                                       |
| `security`                                                                                                                       | [Models::Ops::GetImportTemplateImportsTemplateGetSecurity](../../models/ops/getimporttemplateimportstemplategetsecurity.md)      | :heavy_check_mark:                                                                                                               | The security requirements to use for the request.                                                                                |

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## validate_import_imports_validate_post

Check a CSV file's contents before uploading it. Always answers 200; check `isValid` and `errors` to see whether the file passed.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="validate_import_imports_validate_post" method="post" path="/imports/validate" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ValidateImportImportsValidatePostRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  import_validate_request: Models::Tenanted::ImportValidateRequest.new(
    file_name: 'example.file',
    data: '<value>',
    source: '<value>'
  )
)
res = s.tenanted.imports.validate_import_imports_validate_post(request: req, security: Models::Ops::ValidateImportImportsValidatePostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                    | Type                                                                                                                         | Required                                                                                                                     | Description                                                                                                                  |
| ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                    | [Models::Ops::ValidateImportImportsValidatePostRequest](../../models/operations/validateimportimportsvalidatepostrequest.md) | :heavy_check_mark:                                                                                                           | The request object to use for the request.                                                                                   |
| `security`                                                                                                                   | [Models::Ops::ValidateImportImportsValidatePostSecurity](../../models/ops/validateimportimportsvalidatepostsecurity.md)      | :heavy_check_mark:                                                                                                           | The security requirements to use for the request.                                                                            |

### Response

**[T.nilable(Models::Tenanted::ImportValidationResult)](../../models/operations/importvalidationresult.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_import_imports_import_id_get

Fetch a single import by id. Returns 404 if it does not exist or belongs to an organization your credential cannot access.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_import_imports__import_id__get" method="get" path="/imports/{import_id}" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetImportImportsImportIdGetRequest.new(
  import_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.imports.get_import_imports_import_id_get(request: req, security: Models::Ops::GetImportImportsImportIdGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                        | [Models::Ops::GetImportImportsImportIdGetRequest](../../models/operations/getimportimportsimportidgetrequest.md) | :heavy_check_mark:                                                                                               | The request object to use for the request.                                                                       |
| `security`                                                                                                       | [Models::Ops::GetImportImportsImportIdGetSecurity](../../models/ops/getimportimportsimportidgetsecurity.md)      | :heavy_check_mark:                                                                                               | The security requirements to use for the request.                                                                |

### Response

**[T.nilable(Models::Tenanted::Import)](../../models/operations/import.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## get_import_error_file_imports_import_id_error_file_get

Return download instructions for the validation or import error artifact. Pass `phase=import` for row-processing errors; validation errors are the default.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="get_import_error_file_imports__import_id__error_file_get" method="get" path="/imports/{import_id}/error-file" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::GetImportErrorFileImportsImportIdErrorFileGetRequest.new(
  import_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.imports.get_import_error_file_imports_import_id_error_file_get(request: req, security: Models::Ops::GetImportErrorFileImportsImportIdErrorFileGetSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                            | Type                                                                                                                                                 | Required                                                                                                                                             | Description                                                                                                                                          |
| ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                                            | [Models::Ops::GetImportErrorFileImportsImportIdErrorFileGetRequest](../../models/operations/getimporterrorfileimportsimportiderrorfilegetrequest.md) | :heavy_check_mark:                                                                                                                                   | The request object to use for the request.                                                                                                           |
| `security`                                                                                                                                           | [Models::Ops::GetImportErrorFileImportsImportIdErrorFileGetSecurity](../../models/ops/getimporterrorfileimportsimportiderrorfilegetsecurity.md)      | :heavy_check_mark:                                                                                                                                   | The security requirements to use for the request.                                                                                                    |

### Response

**[T.nilable(Models::Tenanted::ImportErrorFileDownload)](../../models/operations/importerrorfiledownload.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |

## ingest_import_imports_import_id_ingest_post

Import the rows that passed validation. `submitMode` `ALL` requires every row to have passed validation; `VALID_ONLY` imports the rows that passed and skips the rest.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="ingest_import_imports__import_id__ingest_post" method="post" path="/imports/{import_id}/ingest" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::IngestImportImportsImportIdIngestPostRequest.new(
  import_id: '<id>',
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS',
  import_ingest_request: Models::Tenanted::ImportIngestRequest.new(
    submit_mode: Models::Tenanted::Submitmode::VALID_ONLY,
    idempotency_key: '<value>'
  )
)
res = s.tenanted.imports.ingest_import_imports_import_id_ingest_post(request: req, security: Models::Ops::IngestImportImportsImportIdIngestPostSecurity.new(
  tenanted_api_key_header: '<YOUR_API_KEY_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                            | Type                                                                                                                                 | Required                                                                                                                             | Description                                                                                                                          |
| ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| `request`                                                                                                                            | [Models::Ops::IngestImportImportsImportIdIngestPostRequest](../../models/operations/ingestimportimportsimportidingestpostrequest.md) | :heavy_check_mark:                                                                                                                   | The request object to use for the request.                                                                                           |
| `security`                                                                                                                           | [Models::Ops::IngestImportImportsImportIdIngestPostSecurity](../../models/ops/ingestimportimportsimportidingestpostsecurity.md)      | :heavy_check_mark:                                                                                                                   | The security requirements to use for the request.                                                                                    |

### Response

**[T.nilable(Models::Tenanted::ImportIngestResult)](../../models/operations/importingestresult.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 409, 422    | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |