# Data: COVID-19

All files are in [`raw/`](raw/). The project has two separate tracks, and each can be run without the other.

| Track | Files | Tool |
| --- | --- | --- |
| SQL exploration | `CovidDeaths.xlsx`, `covidvaccination.xlsx` | SQL Server |
| Python forecasting | `covid.csv`, `featured.csv` | Jupyter |

```
CovidDeaths.xlsx, covidvaccination.xlsx ─► SQL Server ─► queries/ ─► Tableau

covid.csv ─► 01_eda.ipynb
          ─► 02_data_cleaning.ipynb ─► featured.csv
          ─► 03_model_building.ipynb
```

[Back to project](../README.md)
