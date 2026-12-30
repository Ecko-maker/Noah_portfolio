# Pipelines: Credit-Union Analytics

Databricks Lakeflow job definitions. Each job runs one notebook on the 10th of every month and emails the owner if it fails.

| Job file | Runs | Time (Eastern) |
| --- | --- | --- |
| `nfcu2_card_balance_forecast_monthly_refresh.json` | `NFCU_2` | 9:00 AM |
| `nfcu1_member_targeting_monthly_refresh.json` | `NFCU_1` | 10:00 AM |
| `nfcu3_ai_monthly_briefing.json` | `NFCU_3` | 11:00 AM |

The briefing runs last because it reads the results of the other two. The jobs are timed separately, not chained, so a failed refresh does not stop the briefing.

## Use them

1. Replace `<your-email@example.com>` with your address.
2. Update `notebook_path` to match your workspace.
3. Create a job in Databricks from the JSON.

[Back to project](../README.md)
