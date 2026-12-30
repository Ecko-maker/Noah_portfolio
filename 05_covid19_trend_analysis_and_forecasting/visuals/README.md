# Visuals: COVID-19

| File | Contents |
| --- | --- |
| `Covid Dashboard.twbx` | Interactive Tableau workbook with its data included |
| `Dashboard 1.png`, `Dashboard 1.svg` | Images of the dashboard |
| `forecast_vs_actual.png`, `model_rmse_comparison.png` | Charts from the forecasting notebook |

## Tableau dashboard (to April 2021)

![Tableau dashboard](Dashboard%201.png)

- **Global numbers:** 150,574,977 cases, of which 2.11% were fatal.
- **Deaths by continent:** Europe had the most, followed by North America and South America.
- **Map and line chart:** these show *new cases in a day* as a share of population, not everyone infected so far. The highest was Vatican City, at 0.87% of its small population in one day.
- **Shaded areas on the line chart** are Tableau's automatic forecast, not recorded data.

Open the workbook in Tableau Desktop or the free [Tableau Public](https://public.tableau.com/) app.

## Forecasting charts

### Forecast and actual cases on the test period
![Forecast vs. actual](forecast_vs_actual.png)

### Error by model (lower is better)
![Error by model](model_rmse_comparison.png)

[Back to project](../README.md)
