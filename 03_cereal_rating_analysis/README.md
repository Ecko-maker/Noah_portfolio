# 🥣 What Makes a Breakfast Cereal Rate Well?

![Python](https://img.shields.io/badge/Python-3.10+-blue?logo=python&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-Modeling-F7931E?logo=scikitlearn&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)

An analysis of 76 breakfast cereals. **Sugar is the strongest sign of a low health rating, and fiber the strongest sign of a high one.**

![Correlation of each nutrient with health rating](images/rating_correlations.png)

## Key findings

| Question | Answer |
| --- | --- |
| Which nutrients go with lower ratings? | Sugar (-0.77), fat (-0.42) and sodium (-0.40). Calories do too (-0.67) |
| Which go with higher ratings? | Fiber (+0.56) and protein (+0.45) |
| Do manufacturers differ? | Yes (ANOVA F = 5.89, p < 0.001). Averages run from 34.5 for General Mills to 67.9 for Nabisco |
| Is shelf position linked to calories? | No significant link (p = 0.13) |
| Can nutrients predict the rating? | Yes. Sugar, protein, fat and fiber explain about **81%** of the variation, on average across 200 test splits |

## What a product team could do with this

1. **Cut sugar first.** It has the strongest link to a low rating.
2. **Add fiber.** Including it lifts the model from 66% to 81% of variation explained.
3. **Use the model as a quick screen** for new recipes, before formal testing.

## Method

- Replaced the four missing values with column averages.
- Checked unusual values and kept them, because they are real products such as high-fiber bran cereals.
- Tested relationships with Pearson correlation, ANOVA and chi-square.
- Scored the regression model on 200 different splits, because one small test set can mislead.

## Explore the project

| Folder | Contents |
| --- | --- |
| [`notebooks/`](notebooks/) | Full analysis |
| [`dashboard/`](dashboard/) | Power BI report |
| [`images/`](images/) | Charts |
| [`data/`](data/) | Dataset and column descriptions |

```bash
cd 03_cereal_rating_analysis/notebooks
pip install -r requirements.txt
jupyter notebook cereal_rating_analysis.ipynb
```

## Limitations

The dataset is small, and some manufacturers have very few cereals. The results show links, not causes, and the rating is itself likely calculated from nutrition facts.

---

**Noah Asgodom** · [LinkedIn](https://www.linkedin.com/in/noah-nta) · [noah7nta@gmail.com](mailto:noah7nta@gmail.com) · [Back to portfolio](../README.md)
