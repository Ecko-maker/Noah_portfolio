# Data: Machine Learning Micro-Projects

| File | Rows | Target | Notebook |
| --- | ---: | --- | --- |
| `Ecommerce Customers.txt` | 500 | `Yearly Amount Spent` | Linear Regression |
| `advertising.csv` | 1,000 | `Clicked on Ad` | Logistic Regression |
| `KNN_Project_Data.txt` | 1,000 | `TARGET CLASS` | K Nearest Neighbors |
| `loan_data.csv` | 9,578 | `not.fully.paid` | Decision Trees and Random Forests |
| `Movie_Id_Titles.txt` | 1,682 | none (movie titles) | Recommender Systems |
| `u.data` (**not included**) | about 100,000 | none (movie ratings) | Recommender Systems |

The `.txt` files are comma-separated, so `pd.read_csv` opens them directly. The Support Vector Machines notebook loads the Iris dataset through seaborn.

## About the data

- **E-commerce and advertising:** synthetic. The names, emails and addresses are made up.
- **KNN:** anonymous features with no real-world meaning.
- **Loans:** LendingClub loans from 2007 to 2010. About 15% were not fully repaid.
- **Movies:** MovieLens 100K, collected by GroupLens Research.

## MovieLens ratings

The ratings file is not stored here because GroupLens asks that its data not be redistributed without permission. To run the recommender notebook:

1. Download `ml-100k.zip` from [GroupLens](https://grouplens.org/datasets/movielens/100k/).
2. Unzip it and copy `u.data` into this folder.

The saved notebook output came from a copy with a few extra ratings from a user numbered 0, so some counts may differ slightly.

[Back to project](../README.md)
