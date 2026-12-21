# FilingArtifacts

The `expand=artifacts` bucket: a filing's artifacts resolved by slot.

The attachments API lists a filing's raw attachments but cannot say which is the return
vs the payment; this surfaces that slot resolution. Download each `id` through the
attachments API.


## Fields

| Field                                                                                                                    | Type                                                                                                                     | Required                                                                                                                 | Description                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ |
| `return_artifact`                                                                                                        | [T.nilable(Models::Tenanted::FilingArtifactRef)](../../models/shared/filingartifactref.md)                               | :heavy_minus_sign:                                                                                                       | The filed return document, or null when none is attached.                                                                |
| `payment_artifact`                                                                                                       | [T.nilable(Models::Tenanted::FilingArtifactRef)](../../models/shared/filingartifactref.md)                               | :heavy_minus_sign:                                                                                                       | The payment confirmation document, or null when none is attached.                                                        |
| `additional_artifacts`                                                                                                   | T::Array<[Models::Tenanted::FilingArtifactRef](../../models/shared/filingartifactref.md)>                                | :heavy_minus_sign:                                                                                                       | Every other file on the filing beyond the return and payment slots, including supporting documents the partner uploaded. |