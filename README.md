# Noah Asgodom: Data & AI Portfolio

I turn messy data into clear answers with **SQL, Python and BI dashboards**, and build **AI agents that people can check and control**.

[LinkedIn](https://www.linkedin.com/in/noah-nta) · [noah7nta@gmail.com](mailto:noah7nta@gmail.com)

## Start here

| If you want to see | Look at |
| --- | --- |
| AI agents with safety controls and measured results | [Kestrel](https://github.com/Ecko-maker/kestrel) and [SNF Denial Appeal Agent](https://github.com/Ecko-maker/snf-appeal-agent) |
| Forecasting, machine learning and automated reporting | [Credit-Union Analytics on Databricks](02_credit_union_targeting_and_forecasting/) |
| SQL data cleaning through to a dashboard | [Nashville Housing](01_nashville_housing_analytics/) |
| Judgment about misleading metrics | [Loan repayment case study](07_ml_micro_projects/#highlight-when-85-accuracy-means-nothing) |

## AI projects

These are full applications, each in its own repository.

### [Kestrel: a personal AI agent that asks before it acts](https://github.com/Ecko-maker/kestrel)

Kestrel plans, uses tools and works through multi-step tasks. Risky actions, such as sending a message, wait for a person's approval, and that rule is enforced in code, not in the prompt. Email sending is simulated for now.

- **Capable:** completed 92% of 100 benchmark tasks.
- **Safer:** in a worst-case test where the model always obeys injected instructions, successful attacks fell from 13 of 29 to 0 with a careful user.
- **Cheaper:** sending work to a smaller model I fine-tuned first cut the list-price cost by about 50% and still passed a quality test set in advance.

**Built with:** Python, FastAPI, React, SQLite, MCP, QLoRA fine-tuning, Docker · [Watch the demo (1:50)](https://youtu.be/kglrGnkzt_I)

![An email waiting for approval in Kestrel](https://raw.githubusercontent.com/Ecko-maker/kestrel/main/docs/screenshots/chat-approval-email.png)

### [SNF Denial Appeal Agent: cited appeal letters in about a minute](https://github.com/Ecko-maker/snf-appeal-agent)

When a Medicare Advantage plan denies a skilled nursing facility stay, this app drafts the appeal. Each claim links to a Medicare rule or the clinician's own notes, and nothing can be exported until a person approves the exact text.

- **Accurate:** no fabricated citations across 50 synthetic test cases.
- **Checked:** a second model reviews every claim, and it caught all 54 planted errors.
- **Fast:** a median of 70 seconds from upload to verified draft.

**Built with:** Python, FastAPI, Claude, Chroma, OCR · Tested on synthetic data only, not for use with real patient data

![Reviewing a letter, with each sentence linked to its source](https://raw.githubusercontent.com/Ecko-maker/snf-appeal-agent/main/docs/screenshots/review.png)

## Data projects

| # | Project | Key result | Tools |
| --- | --- | --- | --- |
| 1 | [Nashville Housing](01_nashville_housing_analytics/) | Cleaned 56,000+ home sales and found the median price rose 28% from 2013 to 2016 | DuckDB SQL, Python, Power BI |
| 2 | [Credit-Union Analytics](02_credit_union_targeting_and_forecasting/) | Forecast card balances within 0.57% on a held-out year, and built a contact plan worth about $40,500 | Databricks, scikit-learn, Microsoft Foundry |
| 3 | [Cereal Ratings](03_cereal_rating_analysis/) | Four nutrients explain about 81% of the variation in health ratings | Python, Power BI |
| 4 | [Library Management System](04_library_management_system/) | Designed a seven-table database that shows only 32% of fines are collected | MySQL, Power BI |
| 5 | [COVID-19 Trends](05_covid19_trend_analysis_and_forecasting/) | One-day-ahead forecasts with 11% less error than the baseline | SQL Server, Python, Tableau |
| 6 | [Boston Housing](06_boston_housing/) | Tuned decision tree reaches R² 0.86 on unseen homes, against 0.75 for a linear model | scikit-learn |
| 7 | [Machine Learning Micro-Projects](07_ml_micro_projects/) | Raised the share of bad loans caught from 2% to 59% | scikit-learn, pandas |

## Featured: Credit-Union Analytics on Databricks

Two models answer the questions behind every campaign: *who should we contact*, and *how much should we expect?* Both refresh monthly, track their own accuracy and feed Databricks dashboards. An AI step writes the monthly briefing, and a checker blocks it if any number isn't in the source data.

![Member targeting dashboard](02_credit_union_targeting_and_forecasting/dashboards/screenshots/member_targeting_dashboard.png)

[See the full project](02_credit_union_targeting_and_forecasting/)

## Skills

| Area | Shown in these projects |
| --- | --- |
| **SQL** | Joins, CTEs, window functions, views, database design, data cleaning (MySQL, SQL Server, DuckDB) |
| **Python** | pandas, NumPy, scikit-learn, statsmodels, Matplotlib, Seaborn |
| **Machine learning** | Regression, classification, time-series forecasting, cross-validation, leakage checks, imbalanced data |
| **Applied AI** | Agents, tool use, retrieval (RAG), human approval, evaluation, prompt-injection testing, fine-tuning |
| **Apps and APIs** | FastAPI, React, SQLite, Docker, GitHub Actions |
| **BI and reporting** | Power BI, Tableau, Databricks AI/BI dashboards |
| **Data platforms** | Databricks, Delta Lake, scheduled jobs, Microsoft Foundry |

**Also familiar with:** PostgreSQL, Snowflake, Azure, AWS basics, Postman

## How I work

- **Test on data the model hasn't seen,** and compare it with a simple baseline.
- **Say what the data can't show.** Every project lists its limits.
- **Make it repeatable.** Projects include their code and instructions, plus the data or where to get it.

## Contact

I'd be glad to talk about data, analytics and AI roles: [noah7nta@gmail.com](mailto:noah7nta@gmail.com) or [LinkedIn](https://www.linkedin.com/in/noah-nta).
