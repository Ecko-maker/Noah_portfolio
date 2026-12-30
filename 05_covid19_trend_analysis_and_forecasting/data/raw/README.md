# Raw Data: COVID-19

| File | Rows | Columns | Period | Contents |
| --- | ---: | ---: | --- | --- |
| `CovidDeaths.xlsx` | 85,171 | 26 | Jan 2020 to Apr 2021 | Daily cases, deaths and hospital data by location |
| `covidvaccination.xlsx` | 85,171 | 37 | Jan 2020 to Apr 2021 | Daily tests, vaccinations and country indicators |
| `covid.csv` | 1,143 | 3 | Jan 2020 to Mar 2023 | Worldwide daily and cumulative cases |
| `featured.csv` | 1,129 | 16 | Feb 2020 to Mar 2023 | `covid.csv` plus lag, rolling and calendar features, made by `02_data_cleaning.ipynb` |

**Good to know**

- The two Excel files include totals for continents and the world. Filter to rows where `continent` is filled in to avoid double counting.
- `CovidDeaths.xlsx` has no `total_cases` column, which several queries use. Add it as a running total of `new_cases` per location before running them.

[Back to data](../README.md)
