# KZN Municipalities: Budget vs Actual, 2024-25

A Power BI dashboard comparing what eight KwaZulu-Natal municipalities actually earned and spent with their original budgets.

![Dashboard showing spending](screenshots/dashboard_expenditure.png)
![Dashboard showing revenue](screenshots/dashboard_revenue.png)

## Business question
Which municipalities earned less or spent more than they budgeted for in the 2024-25 financial year, and by how much?

## Key findings
- **Spending:** Newcastle (+19.8%) and Ray Nkonyeni (+19.4%) spent the most above their original budgets. eThekwini was 9.4% over. Across all eight municipalities, spending was 8.3% above budget.
- **Revenue:** Msunduzi (-6.4%) and uMhlathuze (-7.8%) collected less than budgeted. Across all eight, revenue was 2.1% above budget.
- **Msunduzi** is the only municipality of the eight that earned less than budgeted and also spent more (+6.2%).

## Data
National Treasury, [Municipal Money](https://municipaldata.treasury.gov.za), Income and Expenditure (v2), financial year ending 2025, entire year.
- `Audited_Actual.csv`: audited actual amounts
- `Original.csv`: original approved budget

Municipalities: eThekwini, Msunduzi, Newcastle, uMhlathuze, Ray Nkonyeni, KwaDukuza, Alfred Duma and uMdoni.

## Tools
Python (pandas, SQLAlchemy), SQLite, DBeaver, SQL, Power BI (DAX).

## How it works
1. **Load:** `load_sqlite.py` reads both CSV files, cleans the column names, removes subtotal rows (so nothing is counted twice) and writes a staging table to SQLite.
2. **Model:** `sql/build_tables.sql` builds a star schema: one fact table (`fact_incexp`) and two dimensions (`dim_municipality`, `dim_item`). Items are grouped as Revenue, Expenditure or Other using the Treasury's item codes.
3. **Report:** the tables are exported to CSV and loaded into Power BI. Three DAX measures (Actual, Budget, Variance %) drive the dashboard, and a slicer switches between Revenue and Expenditure.

## Validation
- Row counts after loading: 259 audited actual rows and 223 original budget rows.
- Revenue and expenditure totals calculated from line items matched the Treasury's own subtotal rows for every municipality.

## Limitations
- One financial year only, so there is no trend.
- Compared with the **original** budget. Municipalities adjust budgets during the year, so some differences may have been approved.
- Revenue excludes capital grants.
- Only eight of KwaZulu-Natal's municipalities.
- The portal marks this data as being verified for completeness and integrity.
- A difference from budget shows where to ask questions. It does not explain why it happened.
- Debtor (aged debt) data was left out because the download was incomplete.

## Possible next steps
Add earlier years to show trends, use adjusted budgets, include all KZN municipalities, and automate the data download.
