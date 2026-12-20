# VatReturnSection

A group of boxes on the VAT return form.


## Fields

| Field                                                                                           | Type                                                                                            | Required                                                                                        | Description                                                                                     |
| ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| `section_label`                                                                                 | *::String*                                                                                      | :heavy_check_mark:                                                                              | Label of the section.                                                                           |
| `boxes`                                                                                         | T::Array<[Models::Tenanted::VatReturnBox](../../models/shared/vatreturnbox.md)>                 | :heavy_check_mark:                                                                              | Boxes in this section.                                                                          |
| `note`                                                                                          | *T.nilable(::String)*                                                                           | :heavy_minus_sign:                                                                              | Instruction for filing this section in the government portal. Null when the section needs none. |