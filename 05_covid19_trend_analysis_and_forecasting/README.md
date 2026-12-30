# 🦠 COVID-19 Trend Analysis and Forecasting

![SQL Server](https://img.shields.io/badge/SQL%20Server-Exploration-CC2927)
![Python](https://img.shields.io/badge/Python-Forecasting-3776AB?logo=python&logoColor=white)
![Tableau](https://img.shields.io/badge/Tableau-Dashboard-E97627)

Two looks at the pandemic: **SQL and Tableau** to compare countries and continents, and **Python** to forecast daily cases worldwide.

![Forecast and actual daily cases on the test period](visuals/forecast_vs_actual.png)

## Results

### Global picture (SQL and Tableau, to April 2021)

- 150.6 million confirmed cases, of which **2.11%** were fatal
- Europe had the most recorded deaths (about 1.02 million), then North America (about 848,000)
- Andorra had the highest share of its population infected (17.1%)

![COVID-19 Tableau dashboard](visuals/Dashboard%201.png)

### Forecasting daily cases (Python, to March 2023)

Models were trained on 903 days and tested on the next 226, in time order. The bar to beat was a simple rule: *today will match the same day last week*.

| Model | R² | RMSE | MAPE |
| --- | ---: | ---: | ---: |
| **Linear regression** | **0.869** | **98,967** | **16.1%** |
| Random forest | 0.862 | 101,554 | 21.0% |
| Same day last week (baseline) | 0.834 | 111,325 | 18.2% |

- **The simplest model won.** Linear regression cut RMSE by 11% against the baseline and beat every tree model.
- **Reporting follows a weekly cycle.** Weekend counts average about a third lower than weekdays.
- **These are one-day-ahead forecasts.** Each prediction uses actual cases up to the day before, so accuracy further ahead would be lower.

## Explore the project

| Folder | Contents |
| --- | --- |
| [`queries/`](queries/) | SQL for exploration, vaccination progress and Tableau |
| [`notebooks/`](notebooks/) | Exploration, feature engineering and seven models |
| [`visuals/`](visuals/) | Tableau workbook and dashboard images |
| [`data/`](data/) | Source files and descriptions |

**Skills shown:** joins, CTEs, temp tables, window functions and views in SQL; time-series features, time-ordered testing and baselines in Python; dashboard design in Tableau.

## Run it

```bash
cd 05_covid19_trend_analysis_and_forecasting/notebooks
pip install -r requirements.txt
jupyter notebook   # run 01, then 02, then 03
```

For the SQL track, follow the setup steps in [`queries/README.md`](queries/README.md). To view the dashboard, open `visuals/Covid Dashboard.twbx` in Tableau.

## Limitations

Case counts depend on how much each country tested and reported, so differences between countries are not only differences in spread.

---

**Noah Asgodom** · [LinkedIn](https://www.linkedin.com/in/noah-nta) · [noah7nta@gmail.com](mailto:noah7nta@gmail.com) · [Back to portfolio](../README.md)
