# Power BI Dashboard: Library Management System

`Library_Management_PowerBI.pbix` is a one-page report built on the MySQL database.

**What it shows:** loans by book, month, genre and member city, paid and outstanding fines by month, and the fine collection rate.

| Measure | Value |
| --- | ---: |
| Fines issued | $68.00 |
| Fines paid | $22.00 |
| Collection rate | 32.4% |

> **Reading the loan count:** the report counts one row per fine. Two loans have two fines each, so it shows 10 rows for 8 loans.

## Open it

1. Install [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (free, Windows) and open the `.pbix` file. The data is stored inside.
2. To refresh it, run [`02_final_schema_and_queries.sql`](../sql/02_final_schema_and_queries.sql), then connect the report to your `LibraryDB` in **Transform Data → Data Source Settings**.

[Back to project](../README.md)
