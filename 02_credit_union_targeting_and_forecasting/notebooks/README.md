# Notebooks: Credit-Union Analytics

Databricks notebooks saved as Python source files.

| Notebook | Question | Method |
| --- | --- | --- |
| [`NFCU_1`](NFCU_1_Member_Targeting_Regression.py) | Which members should we contact? | Logistic regression vs. gradient boosting, tested on later campaigns |
| [`NFCU_2`](NFCU_2_Credit_Union_Card_Forecasting.py) | How much will card balances grow? | Holt-Winters and SARIMA, with a rolling backtest and simulation |
| [`NFCU_3`](NFCU_3_AI_Monthly_Briefing.py) | What should leaders know this month? | Microsoft Foundry model, with every number checked against the data |

Run `NFCU_1` and `NFCU_2` before `NFCU_3`, which reads the tables they publish.

To run them, import the files into Databricks. The data files are not stored in this repo. See [Data](../README.md#data) and [How to run it](../README.md#how-to-run-it-on-databricks) in the project README.

> Built on public data. Not affiliated with Navy Federal Credit Union.

[Back to project](../README.md)
