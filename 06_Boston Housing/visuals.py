"""Plotting helpers for boston_housing.ipynb.

ModelLearning   - learning curves for decision trees of several depths
ModelComplexity - training vs. validation score as tree depth grows
"""
import matplotlib.pyplot as plt
import numpy as np
from sklearn.model_selection import ShuffleSplit, learning_curve, validation_curve
from sklearn.tree import DecisionTreeRegressor

TRAIN_COLOR = "tab:red"
VALID_COLOR = "tab:green"


def _cv():
    return ShuffleSplit(n_splits=10, test_size=0.2, random_state=0)


def _plot_band(ax, x, scores, color, label):
    """Plot the mean score per x value with a +/- 1 standard deviation band."""
    mean, std = scores.mean(axis=1), scores.std(axis=1)
    ax.plot(x, mean, "o-", color=color, label=label)
    ax.fill_between(x, mean - std, mean + std, color=color, alpha=0.15)


def ModelLearning(X, y, depths=(1, 3, 6, 10)):
    """Draw one learning-curve panel per tree depth, scored with R^2."""
    sizes = np.linspace(2, int(len(X) * 0.8), 9).astype(int)
    fig, axes = plt.subplots(2, 2, figsize=(10, 7), sharex=True, sharey=True)

    for ax, depth in zip(axes.flat, depths):
        model = DecisionTreeRegressor(max_depth=depth, random_state=0)
        sizes_used, train, valid = learning_curve(
            model, X, y, cv=_cv(), train_sizes=sizes, scoring="r2"
        )
        _plot_band(ax, sizes_used, train, TRAIN_COLOR, "Training score")
        _plot_band(ax, sizes_used, valid, VALID_COLOR, "Testing score")
        ax.set_title(f"max_depth = {depth}")
        ax.set_ylim(-0.05, 1.05)

    fig.supxlabel("Number of training points")
    fig.supylabel("R² score")
    axes[0, 0].legend(loc="lower right")
    fig.suptitle("Decision tree learning curves")
    fig.tight_layout()
    plt.show()


def ModelComplexity(X, y, depths=range(1, 11)):
    """Draw training and validation R^2 against max_depth."""
    depths = list(depths)
    train, valid = validation_curve(
        DecisionTreeRegressor(random_state=0), X, y,
        param_name="max_depth", param_range=depths, cv=_cv(), scoring="r2",
    )
    fig, ax = plt.subplots(figsize=(7, 5))
    _plot_band(ax, depths, train, TRAIN_COLOR, "Training score")
    _plot_band(ax, depths, valid, VALID_COLOR, "Validation score")
    ax.set(title="Decision tree complexity", xlabel="Maximum depth",
           ylabel="R² score", ylim=(-0.05, 1.05), xticks=depths)
    ax.legend(loc="lower right")
    fig.tight_layout()
    plt.show()
