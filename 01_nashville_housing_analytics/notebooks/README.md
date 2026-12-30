# Notebooks: Nashville Housing

Run them in this order:

| Notebook | What it does | Output |
| --- | --- | --- |
| [`01_data_cleaning.ipynb`](01_data_cleaning.ipynb) | Cleans the raw data with SQL in DuckDB | `nashville_housing_cleaned` (.csv and .parquet) in `data/processed/` |
| [`02_eda.ipynb`](02_eda.ipynb) | Explores prices by city, age, size and assessed value | Charts in `visuals/` and the Power BI file |

**SQL techniques:** self-join to fill missing addresses, `SPLIT_PART` to separate street, city and state, `CASE WHEN` to standardize Yes/No values, and `ROW_NUMBER()` to remove 104 duplicates.

```bash
pip install -r ../requirements.txt
jupyter notebook
```

The cleaning notebook fails on newer DuckDB releases, so keep the pinned version.

[Back to project](../README.md)
