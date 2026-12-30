# SQL: COVID-19

Written for SQL Server. Run the scripts in order.

| Script | What it does |
| --- | --- |
| [`00_setup.sql`](00_setup.sql) | Creates the database and adds a running total of cases |
| [`01_data_exploration.sql`](01_data_exploration.sql) | Ten queries on cases, deaths and vaccinations |
| [`02_tableau_queries.sql`](02_tableau_queries.sql) | Four queries behind the Tableau dashboard |

## Setup

1. Run the first batch in `00_setup.sql` to create `PortfolioProject`.
2. In SQL Server Management Studio, go to **Tasks → Import Data** and import both Excel files from [`data/raw/`](../data/raw/):
   - `CovidDeaths.xlsx` as `CovidDeaths`
   - `covidvaccination.xlsx` as `CovidVaccinations`
3. Run the rest of `00_setup.sql`, then the other scripts.

## Results (to April 2021)

| Question | Answer |
| --- | --- |
| Share of confirmed cases that were fatal | 2.11% worldwide |
| Country with the most deaths | United States (576,232), then Brazil (403,781) |
| Highest share of people infected | Andorra (17.1%), then Montenegro (15.5%) |
| Continent with the most deaths | Europe (1,016,750) |

**Techniques:** joins, CTEs, temp tables, window functions, views, type conversion and safe division with `NULLIF`.

*The exploration is based on a well-known public SQL tutorial project, rewritten and corrected for this dataset.*

[Back to project](../README.md)
