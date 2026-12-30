# Data: Nashville Housing

| Folder | Contents | Rows |
| --- | --- | ---: |
| [`raw/`](raw/) | Original Excel file, unchanged | 56,477 |
| [`processed/`](processed/) | Cleaned files made by the notebooks | 56,373 |

Cleaning removed 104 duplicate sales.

```
raw/Nashville Housing Data.xlsx
   └─ 01_data_cleaning.ipynb ─► processed/nashville_housing_cleaned (.csv, .parquet)
         └─ 02_eda.ipynb ─► processed/nashville_housing_powerbi.csv ─► Power BI
```

[Back to project](../README.md)
