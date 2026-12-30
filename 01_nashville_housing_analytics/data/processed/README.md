# Processed Data: Nashville Housing

All three files hold the same 56,373 cleaned sales.

| File | Columns | Use it for |
| --- | ---: | --- |
| `nashville_housing_cleaned.parquet` | 21 | Python and SQL (keeps data types) |
| `nashville_housing_cleaned.csv` | 21 | Excel, Tableau and sharing |
| `nashville_housing_powerbi.csv` | 26 | The Power BI dashboard |

**Extra Power BI columns:** `PriceToValue_Ratio`, `PropertyAge` (as of 2024), `SaleYear`, `SaleMonth`, `SaleQuarter`.

**Missing values:** owner, assessed value and building details are blank for more than half of the sales, as in the source. Sale price, date and property address are complete.

Full column list and cleaning rules: [`README_processed.md`](README_processed.md)

[Back to data](../README.md)
