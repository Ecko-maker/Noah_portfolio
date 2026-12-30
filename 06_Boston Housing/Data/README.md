# Data: Boston Housing

| File | Rows | Columns | Used by |
| --- | ---: | ---: | --- |
| `housing.csv` | 489 | 4 | `boston_housing.ipynb` |
| `Boston.csv` | 506 | 13 | The Practice Lab 3.22 handout |

Each row describes a Boston-area neighborhood, not a single house. Neither file has missing values.

## `housing.csv`

A reduced version of the full dataset. 17 rows were removed (16 with a capped price, 1 outlier), and prices were scaled for inflation.

| Column | Meaning |
| --- | --- |
| `RM` | Average number of rooms per home |
| `LSTAT` | Share of residents classed as "lower status" (%) |
| `PTRATIO` | Students per teacher |
| `MEDV` | Median home value in dollars (**target**) |

## `Boston.csv`

Includes the columns above, with `MEDV` in thousands of 1970s dollars, plus:

| Column | Meaning |
| --- | --- |
| `CRIM` | Crime rate per person |
| `ZN` | Share of residential land zoned for large lots (%) |
| `INDUS` | Share of non-retail business land (%) |
| `CHAS` | 1 if the area borders the Charles River, otherwise 0 |
| `NOX` | Nitric oxide concentration (parts per 10 million) |
| `AGE` | Share of owner-occupied homes built before 1940 (%) |
| `DIS` | Weighted distance to five employment centers |
| `RAD` | Index of access to radial highways |
| `TAX` | Property tax rate per $10,000 |

The original dataset's `B` column, derived from the share of Black residents, is not in this file.

**Source:** Harrison and Rubinfeld (1978), "Hedonic housing prices and the demand for clean air."

[Back to project](../README.md)
