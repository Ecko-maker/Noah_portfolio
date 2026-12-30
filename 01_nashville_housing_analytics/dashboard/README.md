# Power BI Dashboard: Nashville Housing

`Nashville_Housing_Dashboard.pbix` is an interactive report on 56,373 cleaned home sales.

| Metric | Value |
| --- | ---: |
| Sales | 56,373 |
| Average sale price | $327,523 |
| Median sale price | $205,700 |
| Sold as vacant | 8.3% |

The average is about $122,000 above the median because a small number of very expensive sales pull it up. The median is the better guide to a typical sale.

**What it shows:** price by year, average price and number of sales by city, vacant vs. occupied sales, assessed value vs. sale price, and a map.

## Open it

1. Install [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (free, Windows).
2. Open the `.pbix` file.
3. If the data doesn't load, go to **Transform Data → Data Source Settings** and point it to `data/processed/nashville_housing_powerbi.csv`.

> **Reading the yearly trend:** nearly all sales are from 2013 to 2016. The data has none from 2017 or 2018 and only two from 2019, so it can't show what prices did after 2016.

## Measures

```dax
Total Properties = COUNTROWS(nashville_housing_powerbi)
Average Sale Price = AVERAGE(nashville_housing_powerbi[SalePrice])
Median Sale Price = MEDIAN(nashville_housing_powerbi[SalePrice])
```

[Back to project](../README.md)
