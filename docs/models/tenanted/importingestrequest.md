# ImportIngestRequest

Body to start importing the validated rows.


## Fields

| Field                                                                                                         | Type                                                                                                          | Required                                                                                                      | Description                                                                                                   |
| ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| `submit_mode`                                                                                                 | [Models::Tenanted::Submitmode](../../models/shared/submitmode.md)                                             | :heavy_check_mark:                                                                                            | ALL requires every row to have passed validation. VALID_ONLY imports the rows that passed and skips the rest. |
| `idempotency_key`                                                                                             | *::String*                                                                                                    | :heavy_check_mark:                                                                                            | Caller-supplied key so a retried import request does not queue twice.                                         |