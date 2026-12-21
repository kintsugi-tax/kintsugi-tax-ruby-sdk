# BackFilingRequestRegistrationInput

A registration and the periods to back-file under it.


## Fields

| Field                                                                                                           | Type                                                                                                            | Required                                                                                                        | Description                                                                                                     |
| --------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| `registration_id`                                                                                               | *::String*                                                                                                      | :heavy_check_mark:                                                                                              | The registration to back-file under.                                                                            |
| `periods`                                                                                                       | T::Array<[Models::Tenanted::BackFilingRequestPeriodInput](../../models/shared/backfilingrequestperiodinput.md)> | :heavy_check_mark:                                                                                              | The periods to back-file, each within the eligible options.                                                     |