# Data: Boston Housing

`housing.csv` has 489 rows and 4 columns, with no missing values. Each row describes a Boston-area neighborhood, not a single house.

| Column | Meaning |
| --- | --- |
| `RM` | Average number of rooms per home |
| `LSTAT` | Share of residents classed as "lower status" (%) |
| `PTRATIO` | Students per teacher |
| `MEDV` | Median home value in dollars (**target**) |

This is a reduced version of the original 506-row dataset. 17 rows were removed (16 with a capped price, 1 outlier), and prices were scaled for inflation. The original's `B` column, derived from the share of Black residents, is not included.

**Source:** Harrison and Rubinfeld (1978), "Hedonic housing prices and the demand for clean air."

[Back to project](../README.md)
