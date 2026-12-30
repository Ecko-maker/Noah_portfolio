# Dashboards: Credit-Union Analytics

Two Databricks AI/BI dashboards that refresh every month.

| File | Answers |
| --- | --- |
| `member_targeting_overview.lvdash.json` | Who is most likely to say yes, and how well does the model rank them? |
| `card_balance_forecast_overview.lvdash.json` | Where are card balances heading over the next 12 months? |

Both also show model accuracy over time and the [AI monthly briefing](../notebooks/NFCU_3_AI_Monthly_Briefing.py).

![Member targeting dashboard](screenshots/member_targeting_dashboard.png)

![Card balance forecast dashboard](screenshots/card_balance_forecast_dashboard.png)

## Import them

1. Run the [notebooks](../notebooks/) first, because the dashboards read the tables they create.
2. In Databricks, go to **Dashboards → Create → Import dashboard from file**.
3. Choose a `.lvdash.json` file and publish it.

[Back to project](../README.md)
