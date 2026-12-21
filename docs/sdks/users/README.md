# Tenanted.Users

## Overview

### Available Operations

* [list_users_users_get](#list_users_users_get) - List organization users

## list_users_users_get

List the people attached to one organization: its members, plus anyone who has been invited and has not accepted yet (`status` `PENDING`). Rows are ordered by email. Requires a user credential (an API key is rejected) that is an Owner or Admin of the organization. Select a client organization with `Organization-Id`; omit `Organization-Id` when the bearer is an Owner or Admin of exactly one portfolio to list the partner firm team instead. Pass `limit` and the opaque `cursor` from a prior response's `nextCursor` to page forward; `hasMore` is false on the last page.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="list_users_users_get" method="get" path="/users" example="default" -->
```ruby
require 'kintsugi_sdk'

Models = ::KintsugiSDK::Models
s = ::KintsugiSDK::OpenApiSDK.new

req = Models::Ops::ListUsersUsersGetRequest.new(
  organization_id: 'orgn_12345',
  connection_id: 'conn_12345',
  entity_id: 'realm_12345',
  entity_source: 'QUICKBOOKS'
)
res = s.tenanted.users.list_users_users_get(request: req, security: Models::Ops::ListUsersUsersGetSecurity.new(
  http_bearer: '<YOUR_BEARER_TOKEN_HERE>'
))

unless res.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                    | Type                                                                                         | Required                                                                                     | Description                                                                                  |
| -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `request`                                                                                    | [Models::Ops::ListUsersUsersGetRequest](../../models/operations/listusersusersgetrequest.md) | :heavy_check_mark:                                                                           | The request object to use for the request.                                                   |
| `security`                                                                                   | [Models::Ops::ListUsersUsersGetSecurity](../../models/ops/listusersusersgetsecurity.md)      | :heavy_check_mark:                                                                           | The security requirements to use for the request.                                            |

### Response

**[T.nilable(Models::Tenanted::OrgUserPage)](../../models/operations/orguserpage.md)**

### Errors

| Error Type                      | Status Code                     | Content Type                    |
| ------------------------------- | ------------------------------- | ------------------------------- |
| Models::Tenanted::ErrorEnvelope | 400, 401, 403, 404, 422         | application/json                |
| Models::Tenanted::ErrorEnvelope | 503                             | application/json                |
| Errors::APIError                | 4XX, 5XX                        | \*/\*                           |