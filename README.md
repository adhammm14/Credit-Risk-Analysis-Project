# LendingClub Credit Risk Analysis | 2007–2018

Analyzed **1.37 million consumer loans** from LendingClub to identify the key drivers of default risk, detect anomalous periods in portfolio performance, and visualize credit risk patterns across borrower segments, geographies, and time.

---

## Dashboard

<img width="1146" height="651" alt="output" src="https://github.com/user-attachments/assets/54a14629-7f6c-4057-afd7-508196adf465" />

---

## Key Findings

**1. Loan grade is the strongest predictor of default risk**
Grade G loans defaulted at **51.20%** — over half of all Grade G borrowers failed to repay. Grade A loans defaulted at just **6.57%**, a 7.8× difference. This confirms LendingClub's grading system correctly tiers borrower risk, but also shows that sub-prime grade loans carry extreme default exposure.

**2. Small business loans are the riskiest purpose category**
Small business loans defaulted at **31.22%**, nearly double the rate of car loans (15.81%) and wedding loans (12.16%). Despite being a smaller segment (15,755 loans), the default concentration in this category represents significant portfolio risk.

**3. DTI above 30 is a critical default threshold**
Default rate more than doubles as DTI increases — from **16.16%** at DTI 0–10 to **35.59%** at DTI 40+. The sharpest inflection occurs at the 30–40 bucket (30.54%), suggesting that borrowers committing more than 30% of income to debt payments become significantly riskier to lend to.

**4. Portfolio default rate doubled from 2009 to 2017**
The annual default rate rose steadily from **12.60% in 2009** to **26.60% in 2017**, reflecting loosening underwriting standards as LendingClub scaled. The quarterly trend shows a clear structural shift beginning in 2014–2015.

**5. Z-score monitoring flagged 2016-Q2 as a WARNING period**
Using a 4-quarter rolling Z-score model, **2016-Q2** was flagged as a statistical WARNING with a default rate spike to **26.40%** (Z = 1.72) — the sharpest single-quarter jump in the dataset. Five additional WARNING periods were detected across the portfolio history (2009-Q1, 2014-Q2, 2015-Q1, 2018-Q3, 2018-Q4).

**6. Southern states carry the highest geographic default risk**
Mississippi (28.33%), Nebraska (27.03%), and Arkansas (25.39%) had the highest default rates among states with sufficient loan volume. The top 10 highest-default states are predominantly Southern and Midwest markets.

---

## Tools & Stack

| Layer | Tool |
|---|---|
| Data Source | LendingClub Public Dataset (Kaggle) |
| Data Storage | MySQL (MySQL Workbench) |
| Analysis | SQL — Window Functions, CTEs, Aggregations |
| Anomaly Detection | Z-Score on Rolling 4-Quarter Default Rate |
| Visualization | Power BI |

---

## SQL Analysis Files

| File | Description |
|---|---|
| `sql/01_schema.sql` | Database setup, indexes, and data verification |
| `sql/02_default_rate.sql` | Baseline default rate by grade, year, and overall |
| `sql/03_rca.sql` | Root Cause Analysis — purpose, DTI bucket, state, grade × purpose |
| `sql/04_zscore.sql` | Z-score anomaly detection on quarterly default rates |

---

## Dataset

**Source:** [LendingClub Loan Data — Kaggle](https://www.kaggle.com/datasets/wordsforthewise/lending-club)

- File used: `accepted_2007_to_2018Q4.csv`
- Filtered to terminal loan statuses only: Fully Paid, Charged Off, Default, Late (31–120 days)
- Final working dataset: **1,366,817 loans** across 11 years

> The raw data file is not included in this repo due to size (~1.8GB). Download from the Kaggle link above and follow the setup steps below.

---

## How to Reproduce

**1. Download the dataset**
```
https://www.kaggle.com/datasets/wordsforthewise/lending-club
```

**2. Set up MySQL**

Open MySQL Workbench and run:
```sql
CREATE DATABASE credit_risk;
USE credit_risk;
```

Import `accepted_2007_to_2018Q4.csv` via Table Data Import Wizard (right-click `credit_risk` → Table Data Import Wizard).

**3. Run SQL files in order**
```
sql/01_schema.sql   → Set up indexes and verify load
sql/02_default_rate.sql  → Baseline default rate analysis
sql/03_rca.sql      → Root cause analysis queries
sql/04_zscore.sql   → Anomaly detection
```

**4. Export results**

For each query result in Workbench: right-click the results grid → Export Resultset → To CSV. Save to the `outputs/` folder.

**5. Open Power BI**

Load the exported CSVs into Power BI Desktop to recreate the dashboard.

---

## Project Structure

```
credit-risk-analysis/
├── sql/
│   ├── 01_schema.sql
│   ├── 02_default_rate.sql
│   ├── 03_rca.sql
│   └── 04_zscore.sql
├── outputs/
│   ├── Grade_default_rate.csv
│   ├── Year_default_rate.csv
│   ├── Default_Purpose.csv
│   ├── Default_Dti.csv
│   ├── Default_State.csv
│   ├── Default_Total.csv
│   ├── ZScore.csv
│   ├── dashboard_screenshot.png
│   └── Credit Risk Analysis Project.pdf
└── README.md
```

---

## About

Built as a portfolio project to demonstrate applied credit risk analysis using SQL and BI tooling — the same techniques used by risk analysts in consumer lending to monitor portfolio health, identify default drivers, and flag anomalous periods for investigation.
