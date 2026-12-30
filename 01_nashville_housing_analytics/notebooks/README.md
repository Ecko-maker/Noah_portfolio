# Notebooks: Nashville Housing

Run them in this order:

| Notebook | What it does | Output |
| --- | --- | --- |
| [`01_data_cleaning.ipynb`](01_data_cleaning.ipynb) | Cleans the raw data with SQL in DuckDB | `data/processed/nashville_housing_cleaned.*` |
| [`02_eda.ipynb`](02_eda.ipynb) | Explores prices by city, age, size and assessed value | Charts in `visuals/` and the Power BI file |

[`Data Info.ipynb`](Data%20Info.ipynb) is a short scratchpad for checking the raw file.

**SQL techniques:** self-join to fill missing addresses, `SPLIT_PART` to separate street, city and state, `CASE WHEN` to standardize Yes/No values, and `ROW_NUMBER()` to remove 104 duplicates.

```bash
pip install duckdb==1.5.4 pandas openpyxl matplotlib seaborn pyarrow jupyter
jupyter notebook
```

The cleaning notebook fails on newer DuckDB releases, so keep the pinned version.

Detailed analysis notes: [`README_EDA.md`](README_EDA.md)

[Back to project](../README.md)
