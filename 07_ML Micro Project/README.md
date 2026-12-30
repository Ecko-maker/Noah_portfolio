# 🤖 Machine Learning Micro-Projects

![Python](https://img.shields.io/badge/Python-3.11+-blue?logo=python&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-Modeling-F7931E?logo=scikitlearn&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-Data-150458?logo=pandas&logoColor=white)

Six short projects, each using a core machine learning method to answer one question.

## Results

| Project | Question | Method | Result |
| --- | --- | --- | --- |
| [E-commerce spending](Machine%20Learning%20with%20Linear%20Regression.ipynb) | Invest in the app or the website? | Linear regression | **The app.** An extra minute there goes with about $39 more yearly spend, against $0.19 for the website |
| [Ad clicks](Machine%20Learning%20with%20Logistic%20Regression.ipynb) | Who will click an ad? | Logistic regression | **98%** accuracy on 300 test users |
| [Anonymous features](ML%20with%20K%20Nearest%20Neighbors.ipynb) | How much does choosing K matter? | K-nearest neighbors | Accuracy rose from **72% to 83%** after tuning K |
| [Loan repayment](Machine%20Learning%20with%20Decision%20Trees%20and%20Random%20Forests.ipynb) | Which loans won't be repaid? | Trees, random forest, weighted logistic regression | Bad loans caught rose from **2% to 59%**, with more false alarms |
| [Iris flowers](ML%20with%20Support%20Vector%20Machines.ipynb) | Which species is it? | Support vector machine | **44 of 45** test flowers correct |
| [Movie recommendations](Recommender%20Systems%20with%20Python.ipynb) | What should a Star Wars fan watch next? | Rating correlation | Top picks: *The Empire Strikes Back* and *Return of the Jedi* |

## Highlight: when 85% accuracy means nothing

The random forest on the loan data scored 85% accuracy, which sounds good. But about 85% of the loans were repaid, so predicting "repaid" for everyone scores the same. The forest had caught only 10 of 443 bad loans.

| Model | Accuracy | Bad loans caught | Flagged loans that were bad |
| --- | ---: | ---: | ---: |
| Predict "repaid" for everyone | 85% | 0% | n/a |
| Random forest (default) | 85% | 2% | 53% |
| Logistic regression (balanced classes) | 63% | **59%** | 23% |

The better choice depends on what a missed bad loan costs compared with turning away a good borrower. The signal in these features is modest (cross-validated ROC AUC of 0.68), so the model suits flagging loans for review, not automatic decisions.

## Selected charts

**Choosing K:** cross-validated error drops quickly, then levels off. K = 42 had the lowest error.

![Cross-validated error by K](images/knn_choosing_k.png)

**Ad clicks:** time on site plotted against daily internet use shows two clear groups, which is why a simple model works so well.

![Time on site vs. internet usage](images/ads_site_time_vs_internet_usage.png)

## Skills shown

- Regression, classification and recommendation
- Feature scaling, dummy variables and train/test splits
- Cross-validation and grid search
- Choosing metrics for imbalanced data
- Turning model output into a business answer

## Run it

```bash
cd "07_ML Micro Project"
pip install -r requirements.txt
jupyter notebook
```

Five notebooks run as they are (Iris downloads its data through seaborn). The movie recommender also needs the MovieLens ratings file. See [`Data/README.md`](Data/README.md#movielens-ratings) for the download steps.

## Good to know

- The e-commerce and advertising datasets are synthetic, so their results show the method, not real customer behavior.
- Tree and forest scores can shift slightly between scikit-learn versions.
- These are guided learning projects that use well-known course datasets.

---

**Noah Asgodom** · [LinkedIn](https://www.linkedin.com/in/noah-nta) · [Back to portfolio](../README.md)
