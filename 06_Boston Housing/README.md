# 🏡 Boston Housing: Predicting Home Prices with a Decision Tree

![Python](https://img.shields.io/badge/Python-3.11+-blue?logo=python&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-Modeling-F7931E?logo=scikitlearn&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-Data-150458?logo=pandas&logoColor=white)

**Can three facts about a neighborhood predict what its homes are worth?** A tuned decision tree explains **86%** of the variation in prices on homes it has never seen, using only room count, poverty level and student-teacher ratio.

![Actual vs. predicted prices on the test set](images/actual_vs_predicted.png)

## Results

Scored on 98 held-out homes (20% of the data):

| Model | R² | Mean absolute error | RMSE |
| --- | ---: | ---: | ---: |
| Always predict the mean price | -0.01 | $148,975 | $190,250 |
| Linear regression | 0.75 | $72,530 | $95,435 |
| **Tuned decision tree (depth 4)** | **0.86** | **$56,478** | **$71,479** |

The cross-validated R² during tuning was about 0.77, so the test score is probably on the optimistic side for a dataset this small.

## Approach

1. **Explore:** check how each feature relates to price.
2. **Diagnose:** use learning curves to see whether more data would help, and a complexity curve to find where the tree starts to overfit.
3. **Tune:** grid search over tree depths 1 to 10, with 10 shuffled cross-validation splits.
4. **Evaluate:** score the final model on the test set against two simpler models.
5. **Apply:** estimate prices for three example clients.

Validation score peaks at depth 3 to 4. Deeper trees keep improving on the training data but get worse on new data:

![Training and validation score by tree depth](images/complexity_curve.png)

## What drives price

| Feature | Meaning | Correlation with price |
| --- | --- | ---: |
| `LSTAT` | Share of residents classed as "lower status" (%) | -0.76 |
| `RM` | Average number of rooms | +0.70 |
| `PTRATIO` | Students per teacher | -0.52 |

## Limitations

- **Ethics:** the original dataset included a feature built from the share of Black residents, and scikit-learn has removed the dataset for that reason. That column is not in either file here, but `LSTAT` is still a socioeconomic proxy. Treat this as a learning exercise, not a pricing tool.
- **Age:** the data describes 1970s Boston, with prices scaled for inflation.
- **Size:** there are only 489 rows, and a depth-4 tree can predict at most 16 different prices.

## Run it

```bash
cd "06_Boston Housing"
pip install -r requirements.txt
jupyter notebook boston_housing.ipynb
```

## Files

| Path | Contents |
| --- | --- |
| [`boston_housing.ipynb`](boston_housing.ipynb) | Full analysis with saved output |
| [`visuals.py`](visuals.py) | Learning-curve and complexity-curve plots |
| [`Data/`](Data/) | Datasets and data dictionary |
| [`images/`](images/) | Charts exported from the notebook |
| [`Practice Lab 3.22`](Practice%20Lab%203.22_Cleaning%20the%20Boston%20Housing%20dataset.pdf) | Course handout on cleaning `Boston.csv` with pandas, kept for reference |

*This is a guided learning project based on a well-known machine learning course exercise.*

---

**Noah Asgodom** · [LinkedIn](https://www.linkedin.com/in/noah-nta) · [Back to portfolio](../README.md)
