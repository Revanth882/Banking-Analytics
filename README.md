# Banking Analytics

An end-to-end banking analytics project covering **loan performance** and **debit/credit transaction analysis**. The project uses Excel, MySQL, Power BI and Tableau to explore banking operations, measure key performance indicators (KPIs), and communicate business insights through dashboards.

## Project Overview

This repository contains two related analytics case studies:

### 1. Banking Analytics — Loans, Repayments and Branch Performance

Analyzes loan and repayment data to understand lending activity, customer and product distribution, repayment behavior, delinquency, defaults, and branch performance.

**Scope stated in the project presentation:**
- 2,000 loans
- 870 clients
- 180 branches
- Loan period: 2015–2023

**Analysis areas:**
- Loan amount and funded amount
- Loan growth and product distribution
- Principal recovery and interest income
- On-time repayment, delinquency and default
- Branch and customer performance

### 2. Debit and Credit Transaction Analytics

Analyzes 100,000 banking transactions across six banks and six branches for January–December 2024.

**Analysis areas:**
- Total credit and debit amounts
- Credit-to-debit ratio and net transaction amount
- Monthly transaction activity
- Transaction amounts by bank and branch
- Transaction-method distribution
- Month-over-month branch growth
- High-amount transaction flags and suspicious-transaction frequency

> The high-risk analysis in this project uses transaction-amount percentiles as a flag. It should be interpreted as an analytical indicator, not as confirmation of fraud.

## Tools and Technologies

| Tool | How it was used |
|---|---|
| Microsoft Excel | Data exploration, PivotTables, summaries and interactive dashboards |
| MySQL | KPI calculations, joins, aggregations, CTEs and window functions |
| Power BI | Interactive dashboards and visual analysis |
| Tableau | Interactive dashboards and visual exploration |
| PowerPoint | Project presentation and communication of findings |

## Repository Structure

```text
Banking-Analytics/
│
├── Datasets/
│   ├── Banking_Data_clean.xlsx
│   └── Debit_Credit_Banking_Data.xlsx
│
├── Excel/
│   ├── Excel_Bank_Analytics_Dashboard.xlsx
│   └── Excel_Credit_Debit_Dashboard.xlsx
│
├── MySQL/
│   ├── MySql_Bank_Analytics.sql
│   └── MySql_Credit_Debit_Analytics.sql
│
├── PowerBI/
│   ├── PowerBi_Bank_Analytics_Dashboard.pbix
│   └── PowerBi_Credit_Debit_Dashboard.pbix
│
├── Tableau/
│   ├── Tableau_Bank_Analytics_Dashboard.twbx
│   └── Tableau_Credit_Debit_Dashboard.twbx
│
├── Presentation/
│   └── Final_Banking_Analytics_Presentation.pptx
│
└── README.md
```

*The folder and file names above are recommended names. Rename your files to match this structure when arranging the repository.*

## Key Findings

The following findings are summarized in the project presentation:

### Loan and Repayment Analysis
- Approximately **₹5.24 crore** in funded loans.
- **99.1% principal recovery rate**.
- Lending exposure is concentrated in Services and Trade, while Grade B accounts for 84% of loans.
- The presentation reports **10.35% delinquency**, **5% default**, and **71.05% on-time repayment**.
- Branch performance varies; the presentation highlights negative growth for North Branch during February–November.

### Debit and Credit Analysis
- Approximately **₹12.76 crore** in credit transactions and **₹12.73 crore** in debit transactions.
- Credit-to-debit ratio reported as **100.25%**.
- Transaction activity is broadly distributed across banks, branches and transaction methods.

*These are project-reported results. Review the dashboards and SQL outputs for the metric definitions and calculation details.*

## SQL Concepts Demonstrated

The SQL scripts include examples of:
- Aggregate functions such as `SUM()`, `COUNT()` and `AVG()`
- Conditional aggregation using `CASE`
- Joins
- Common Table Expressions (CTEs)
- Window functions such as `LAG()` and `PERCENT_RANK()`
- Grouping, sorting and KPI calculations
- Handling blank values with `NULLIF()`

## How to Explore the Project

1. Open the relevant Excel workbook to explore the PivotTables, summaries and dashboards.
2. Open the `.sql` files in MySQL Workbench and review the KPI queries. The scripts reference the databases `banking_analytics` and `credit_debit_analytics`; create or import the corresponding tables before running them.
3. Open the `.pbix` files in Power BI Desktop. If prompted, update the data-source paths to match the location of the datasets on your computer.
4. Open the `.twbx` files in Tableau Desktop or Tableau Public, where supported.
5. View the PowerPoint presentation for a summary of the objectives, dashboards, findings and recommendations.

## Files and Data Notes

- `Banking_Data_clean.xlsx` contains the banking analysis tables, including client, branch, product, loan and repayment data, plus a combined fact sheet.
- `Debit_Credit_Banking_Data.xlsx` contains the debit and credit transaction dataset.
- The project presentation describes the banking and transaction datasets and summarizes the reported findings.
- Dashboard files may require their original data sources or updated local file paths to refresh correctly.

## Business Recommendations

The project presentation proposes three broad actions:
1. **Diversify the loan portfolio** across products, grades and branches.
2. **Strengthen credit-risk monitoring and collections**, including attention to lower-rated branches.
3. **Standardize KPI definitions and refresh practices** across SQL, Excel, Tableau and Power BI.

## Disclaimer

This repository is intended for learning and portfolio demonstration. The analysis and recommendations are based on the datasets and assumptions used in the project. Transaction-amount percentile flags are not a substitute for a validated fraud-detection model.

---

**Author:** Revanth Kumar
