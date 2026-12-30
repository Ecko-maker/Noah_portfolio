# Notebooks: COVID-19 Forecasting

Run them in order.

| Notebook | What it does |
| --- | --- |
| [`01_eda.ipynb`](01_eda.ipynb) | Explores trend, weekly pattern and autocorrelation |
| [`02_data_cleaning.ipynb`](02_data_cleaning.ipynb) | Builds 14 features and splits the data by date |
| [`03_model_building.ipynb`](03_model_building.ipynb) | Compares seven models with two simple baselines |
| [`utils.py`](utils.py) | Shared functions |

**Why split by date?** Shuffling days would let the model learn from the future and make its scores look better than they are. Training uses 903 days (to 26 July 2022) and testing uses the next 226.

## Results

| Model | MAE | RMSE | MAPE | R² |
| --- | ---: | ---: | ---: | ---: |
| **Linear regression** | 65,059 | **98,967** | 16.1% | **0.869** |
| Ridge | 65,005 | 99,003 | 16.1% | 0.869 |
| Lasso | 65,009 | 99,005 | 16.1% | 0.869 |
| Random forest | 74,656 | 101,554 | 21.0% | 0.862 |
| K-nearest neighbors | 77,969 | 102,732 | 25.8% | 0.859 |
| Gradient boosting | 81,363 | 108,655 | 24.0% | 0.842 |
| *Same day last week (baseline)* | 74,271 | 111,325 | 18.2% | 0.834 |
| Decision tree | 93,340 | 134,993 | 23.4% | 0.756 |
| *Last training value (baseline)* | 742,448 | 785,583 | 312.3% | -7.269 |

```bash
pip install -r requirements.txt
jupyter notebook
```

[Back to project](../README.md)
