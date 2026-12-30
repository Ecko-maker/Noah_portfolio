# Raw Data: Nashville Housing

`Nashville Housing Data.xlsx` is the original public dataset, left unchanged: 56,477 property sales and 19 columns. Sales run from 2013 to 2016, plus two from 2019.

| Problem in the raw data | How it is fixed |
| --- | --- |
| Some property addresses are missing | Filled from other sales of the same parcel |
| Street, city and state share one column | Split into separate columns |
| `SoldAsVacant` mixes Y, N, Yes and No | Standardized to Yes and No |
| 104 duplicate sales | Removed |
| Owner, value and building details are blank for more than half of sales | Left blank, because there is no reliable way to fill them |

The cleaning is done in [`01_data_cleaning.ipynb`](../../notebooks/01_data_cleaning.ipynb).

[Back to data](../README.md)
