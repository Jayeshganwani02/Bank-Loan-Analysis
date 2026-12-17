# Bank-Loan-Analysis# 🏦 Bank Loan Analysis | SQL & Power BI

## 📌 Project Overview
This project analyzes bank loan applications, funding, repayments, and borrower characteristics using **SQL Server** and **Power BI**. It combines SQL-based KPI analysis with a three-page interactive dashboard to help understand loan portfolio performance and lending trends.

## 🛠️ Tools & Technologies
- **SQL Server:** Data querying, aggregation, and KPI validation
- **Power BI:** Interactive reporting and data visualization
- **CSV:** Source dataset (`financial_loan.csv`)
- **DAX / Power Query:** Power BI calculations and data preparation, where applicable

## 🎯 Project Objectives
- Monitor loan applications, total funded amount, and total amount received.
- Analyze average interest rates and debt-to-income (DTI) ratios.
- Compare good versus bad loan performance.
- Explore monthly, geographic, and borrower-level lending patterns.
- Provide a detailed, filterable view of individual loan records.

## 📊 Key Performance Indicators
| KPI | Dashboard Value |
| Total Loan Applications | 38.6K |
| Total Funded Amount | $435.8M |
| Total Amount Received | $473.1M |
| Average Interest Rate | 12.05% |
| Average DTI | 13.3% |
| Good Loan Percentage | 86.2% |
| Bad Loan Percentage | 13.8% |
*Values are shown as displayed in the dashboard screenshots.*

## 📈 Dashboard Pages
1. Summary Dashboard
![Bank Loan Summary Dashboard](SUMMARY.png)
Highlights overall KPIs, good and bad loans, funded/received amounts, and a loan-status performance table.
2. Overview Dashboard
![Bank Loan Overview Dashboard](OVERVIEW.png)
Explores monthly funding trends, state-level lending, loan terms, employment length, loan purpose, and home ownership.
3. Details Dashboard
![Bank Loan Details Dashboard](DETAILS.png)
Provides loan-level information such as ID, purpose, grade, home ownership, issue date, interest rate, installment, and amounts funded and received. Interactive slicers support exploration.

## 💻 SQL Analysis
The [`SQLQuery.sql`](SQLQuery.sql) file includes queries for:
- Application counts and month-to-date comparisons
- Total funded and received amounts
- Average interest rate and DTI
- Good/bad loan classification by loan status
- Loan-status summaries
- Monthly, state, term, employment, purpose, and home-ownership breakdowns
SQL techniques include `COUNT`, `SUM`, `AVG`, `CASE`, `WHERE`, `GROUP BY`, `ORDER BY`, `MONTH`, and `DATENAME`.

## 🔍 Key Insights
- **86.2%** of applications are categorized as good loans, versus **13.8%** bad loans.
- Good loans account for approximately **$370.2M** in funded amount; bad loans account for approximately **$65.5M**.
- Monthly funded amounts generally increase toward year-end in the displayed report.
- Debt consolidation is a major loan purpose by funded amount.
- The dashboard shows differences in funded amounts across states, loan terms, and employment lengths.
*These are descriptive findings from the dashboard, not predictions or profitability measures.*

## 📁 Repository Files
All files are stored in the repository root:
| File | Purpose |
| `Bank loan Analysis_dashboard.pbix` | Power BI report file |
| `SQLQuery.sql` | SQL analysis queries |
| `financial_loan.csv` | Source dataset |
| `BANK LOAN REPORT (BRD).docx` | Business requirements document |
| `BANK LOAN REPORT QUERY DOCUMENT.docx` | SQL query documentation |
| `SUMMARY.png` | Summary dashboard screenshot |
| `OVERVIEW.png` | Overview dashboard screenshot |
| `DETAILS.png` | Details dashboard screenshot |
| `README.md` | Project documentation |

## ▶️ How to Explore the Project
1. View the dashboard screenshots above for a quick overview.
2. Download and open `Bank loan Analysis_dashboard.pbix` in Power BI Desktop to explore the report, if the required data connections are available.
3. Review `SQLQuery.sql` to understand the metric calculations and segmented analyses.
4. Consult the BRD and query document for project requirements and supporting documentation.
> **Data note:** Before publishing or reusing `financial_loan.csv`, ensure the data is permitted for public sharing and contains no confidential borrower information.

## 🎯 Skills Demonstrated
SQL querying · Financial KPI analysis · Dashboard design · Data visualization · Loan portfolio analysis · Business reporting

## 👤 Author
**Jayesh Ganwani**  
