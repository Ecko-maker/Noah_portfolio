# Report: What Drives Nashville Home Prices?

## Summary

This report covers 56,373 property sales in the Nashville area, almost all from 2013 to 2016. Prices rose steadily over that time. Assessed value and size are the clearest signals of what a home sells for.

## Findings

### 1. Use the median, not the average

The average sale price ($327,523) is about $122,000 above the median ($205,700). A small number of very expensive sales cause the gap.

![Sale price distribution](../visuals/01_saleprice_distribution.png)

### 2. Median prices rose every year from 2013 to 2016

| Year | Sales | Median price | Average price |
| --- | ---: | ---: | ---: |
| 2013 | 11,292 | $180,000 | $244,577 |
| 2014 | 14,274 | $195,000 | $334,352 |
| 2015 | 16,734 | $214,500 | $399,936 |
| 2016 | 14,071 | $229,535 | $301,071 |

The average peaks in 2015, but that reflects very large individual sales, not a change in the typical home.

### 3. Location matters

| City | Sales | Median price | Average price |
| --- | ---: | ---: | ---: |
| Nashville | 40,216 | $230,000 | $366,625 |
| Antioch | 6,286 | $157,900 | $252,755 |
| Hermitage | 3,126 | $173,000 | $199,902 |
| Madison | 2,114 | $125,000 | $136,537 |
| Brentwood | 1,696 | $278,573 | $312,258 |
| Old Hickory | 1,415 | $149,900 | $191,083 |

Nashville has the highest average price, but Brentwood's typical home costs more. When the top 1% of sales are left out, Brentwood also leads on average, as the chart shows.

![Sale price by city](../visuals/02_saleprice_by_city.png)

### 4. Assessed value is the strongest signal

The correlation with sale price is 0.79. Among sales with an assessed value, 75% sold for more than it, and the typical sale was about 19% above.

![Assessed value vs. sale price](../visuals/03_totalvalue_vs_saleprice.png)

### 5. Three-bedroom homes are the core of the market

They are the most common size where bedrooms are recorded (12,852 sales), with a median of $175,000. Four-bedroom homes have a median of $299,900.

![Bedrooms vs. sale price](../visuals/05_bedrooms_vs_saleprice.png)

## Recommendations

- **Report medians** when describing the market, by city and by year.
- **Compare like with like.** Three-bedroom homes offer the most comparable sales.
- **For a price model,** start with assessed total value, location, age and bedrooms. Use total value alone, not with land and building value, because they overlap.
- **Add sales after 2016** before drawing any conclusion about current prices or market cycles.

## Limitations

Assessed value and building details are missing for more than half of the sales, so findings 4 and 5 cover only part of the data. This is a description of past sales, not investment advice.

[Back to project](../README.md)
