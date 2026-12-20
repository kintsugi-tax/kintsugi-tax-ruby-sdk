# BackFilingRequestPeriod

One eligible back-filing period for a registration.


## Fields

| Field                                                                | Type                                                                 | Required                                                             | Description                                                          |
| -------------------------------------------------------------------- | -------------------------------------------------------------------- | -------------------------------------------------------------------- | -------------------------------------------------------------------- |
| `start_date`                                                         | [Date](https://ruby-doc.org/stdlib-2.6.1/libdoc/date/rdoc/Date.html) | :heavy_check_mark:                                                   | First day of the period, as YYYY-MM-DD.                              |
| `end_date`                                                           | [Date](https://ruby-doc.org/stdlib-2.6.1/libdoc/date/rdoc/Date.html) | :heavy_check_mark:                                                   | Last day of the period, as YYYY-MM-DD.                               |
| `label`                                                              | *::String*                                                           | :heavy_check_mark:                                                   | Human-readable period label.                                         |