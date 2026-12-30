# SQL: Library Management System

Written for MySQL 8.0. Each script creates its own database and can be run by itself.

| Script | Database | Contents |
| --- | --- | --- |
| [`01_initial_schema.sql`](01_initial_schema.sql) | `LibraryDB_v1` | First design, with indexes and five views |
| [`02_final_schema_and_queries.sql`](02_final_schema_and_queries.sql) | `LibraryDB` | Final design, data and ten queries |

The final version links each loan to a staff member and adds book prices, member cities and automatic IDs.

## Queries in the final script

| # | Purpose | Technique |
| --- | --- | --- |
| 1 | Find duplicate ISBNs | `GROUP BY`, `HAVING` |
| 2 | Remove duplicate books | `DELETE` with a self-join |
| 3 | List all members and their loans | `LEFT JOIN` |
| 4 | Check that every loan has a member | `RIGHT JOIN` |
| 5 | Audit members and loans together | Full join, using `UNION` |
| 6 | Average fine | `AVG` |
| 7 | Members who borrow more than average | Correlated subquery |
| 8 | Most borrowed book | Subquery |
| 9 | One reporting table for Power BI | Seven-table join |
| 10 | Fines paid, outstanding and collection rate | Conditional aggregation |

## Data in the final script

22 authors, 6 genres, 50 books, 25 members, 4 staff, 8 loans and 10 fines. Members, staff, loans and fines are made up.

[Back to project](../README.md)
