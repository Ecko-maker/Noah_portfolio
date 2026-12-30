# Charts: Nashville Housing

Made by [`02_eda.ipynb`](../notebooks/02_eda.ipynb). The charts leave out the top 1% of sale prices so that typical sales are readable, which makes averages here lower than on the dashboard.

### Sale prices are strongly skewed
Most homes sold for under $330,000, with a long tail of expensive sales.

![Sale price distribution](01_saleprice_distribution.png)

### Brentwood has the highest average price
Nashville has by far the most sales.

![Sale price by city](02_saleprice_by_city.png)

### Assessed value tracks sale price closely
The correlation is 0.79.

![Assessed value vs. sale price](03_totalvalue_vs_saleprice.png)

### The oldest and newest homes sell for more
Homes built around 1980 have the lowest median price.

![Year built vs. sale price](04_yearbuilt_vs_saleprice.png)

### Three-bedroom homes sell most often
Median price rises steadily up to five bedrooms. Larger homes are too few to show a clear pattern.

![Bedrooms vs. sale price](05_bedrooms_vs_saleprice.png)

### Assessed value has the strongest link to price
Year built has almost no straight-line relationship with price (0.04), because both old and new homes sell for more.

![Correlation heatmap](06_correlation_heatmap.png)

[Back to project](../README.md)
