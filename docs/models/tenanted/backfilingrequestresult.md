# BackFilingRequestResult

The filings created by a back-filing request (unapproved BACK_FILING rows).


## Fields

| Field                                                               | Type                                                                | Required                                                            | Description                                                         | Example                                                             |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `created`                                                           | T::Array<[Models::Tenanted::Filing](../../models/shared/filing.md)> | :heavy_check_mark:                                                  | The BACK_FILING filings created by this request, unapproved.        |                                                                     |
| `total_created`                                                     | *::Integer*                                                         | :heavy_check_mark:                                                  | How many filings were created.                                      | 2                                                                   |