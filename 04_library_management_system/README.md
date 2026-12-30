# 📚 Library Management System

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)

A relational database for a library, from schema design to a Power BI dashboard. It answers practical questions: **which books are out, who owes fines, and how much is being collected?**

![Outstanding fines by member and loans by genre](images/fines_and_loans.png)

## What the sample data shows

| Measure | Value |
| --- | ---: |
| Fines issued | $68.00 |
| Fines collected | $22.00 (**32%**) |
| Fines outstanding | $46.00, owed by 4 members |
| Books still out | 2 of 8 loans |
| Members who have never borrowed | 20 of 25 |

The Hobbit is the most borrowed book, and Fantasy the most borrowed genre. The data is made up and small on purpose: it proves the design and queries work.

## Database design

Seven tables linked by primary and foreign keys:

```mermaid
erDiagram
    AUTHORS ||--o{ BOOKS : writes
    GENRES ||--o{ BOOKS : classifies
    BOOKS ||--o{ LOANS : "is borrowed in"
    MEMBERS ||--o{ LOANS : takes
    STAFF ||--o{ LOANS : processes
    LOANS ||--o{ FINES : "can lead to"
```

- **No repeated data.** Authors, genres, members and staff are each stored once and linked by ID.
- **Protected links.** Foreign keys stop a loan from pointing to a book or member that doesn't exist.
- **Ready for reporting.** One query joins all seven tables into a single table for Power BI.

## SQL shown

Table design, inner, left, right and full joins, subqueries, correlated subqueries, aggregation, views, indexes and data quality checks. See the [query list](sql/).

## Explore the project

| Folder | Contents |
| --- | --- |
| [`sql/`](sql/) | Database scripts and queries |
| [`erd/`](erd/) | Full table diagram |
| [`dashboard/`](dashboard/) | Power BI report |
| [`images/`](images/) | Chart |

## Run it

```bash
cd 04_library_management_system/sql
mysql -u root -p < 02_final_schema_and_queries.sql
```

This creates the `LibraryDB` database, loads the data and runs all ten queries.

*Built as a capstone for CIS 203, Relational Databases.*

---

**Noah Asgodom** · [LinkedIn](https://www.linkedin.com/in/noah-nta) · [noah7nta@gmail.com](mailto:noah7nta@gmail.com) · [Back to portfolio](../README.md)
