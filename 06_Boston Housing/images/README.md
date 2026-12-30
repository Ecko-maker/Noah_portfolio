# Images: Boston Housing

Charts exported from [`boston_housing.ipynb`](../boston_housing.ipynb).

### Actual vs. predicted prices
Points near the dashed line are good predictions. The horizontal bands appear because the tree can only output a fixed set of prices.

![Actual vs. predicted](actual_vs_predicted.png)

### Complexity curve
Validation score peaks at depth 3 to 4, then falls as the tree overfits.

![Complexity curve](complexity_curve.png)

### Learning curves
At depth 1 the model is too simple. At depth 10 it memorizes the training data. At depth 3 the two curves meet, so more data would add little.

![Learning curves](learning_curves.png)

[Back to project](../README.md)
