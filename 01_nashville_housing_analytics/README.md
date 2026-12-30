# 🏠 Nashville Housing: From Raw Data to Dashboard

![Python](https://img.shields.io/badge/Python-3.10+-blue?logo=python&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-SQL-FFF000?logo=duckdb&logoColor=black)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)

**What drives home prices in Nashville?** This project cleans 56,477 raw property sales with SQL, explores them in Python and presents them in Power BI.

![Median sale price by bedrooms](visuals/05_bedrooms_vs_saleprice.png)

## Key findings

- **The typical home sold for $205,700.** The average is far higher at $327,523, because a few very expensive sales pull it up. The median is the better guide.
- **Median prices rose 28% in three years,** from $180,000 in 2013 to $229,535 in 2016.
- **Nashville itself accounts for 71% of sales.** Brentwood has the higher median price ($278,573, against $230,000 in Nashville).
- **Assessed value is the best single guide to price** (correlation 0.79). Three in four homes sold for more than their assessed value.
- **The oldest and newest homes sell for more.** Homes built around 1980 have the lowest median price.

## How it works

```mermaid
flowchart LR
    A[Raw Excel<br>56,477 rows] --> B[SQL cleaning<br>DuckDB]
    B --> C[Clean data<br>56,373 rows]
    C --> D[Exploration<br>Python]
    D --> E[Dashboard<br>Power BI]
```

| Cleaning step | SQL technique |
| --- | --- |
| Convert sale dates | `TRY_CAST` |
| Fill missing property addresses | Self-join on parcel ID with `COALESCE` |
| Split addresses into street, city and state | `SPLIT_PART` |
| Standardize Y, N, Yes and No | `CASE WHEN` |
| Remove 104 duplicate sales | `ROW_NUMBER()` window function |

## Explore the project

| Folder | Contents |
| --- | --- |
| [`notebooks/`](notebooks/) | SQL cleaning and Python exploration |
| [`visuals/`](visuals/) | Six charts with short explanations |
| [`dashboard/`](dashboard/) | Power BI report |
| [`reports/`](reports/) | Findings and recommendations |
| [`data/`](data/) | Raw and cleaned data |

## Run it

```bash
cd 01_nashville_housing_analytics
pip install -r requirements.txt
jupyter notebook   # run notebooks/01_data_cleaning.ipynb, then 02_eda.ipynb
```

## Limitations

- Nearly all sales are from 2013 to 2016. There are none from 2017 or 2018 and only two from 2019, so the data can't show what happened after 2016.
- Assessed value and building details are missing for more than half of the sales.

---

**Noah Asgodom** · [LinkedIn](https://www.linkedin.com/in/noah-nta) · [noah7nta@gmail.com](mailto:noah7nta@gmail.com) · [Back to portfolio](../README.md)
