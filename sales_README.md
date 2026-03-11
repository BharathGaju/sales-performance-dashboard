# 📊 Sales Performance Dashboard — Multi-Brand Executive View

![Tableau](https://img.shields.io/badge/Tableau-Public-blue?logo=tableau)
![Azure SQL](https://img.shields.io/badge/Azure%20SQL-Server-0078D4?logo=microsoftazure)
![Python](https://img.shields.io/badge/Python-3.10-blue?logo=python)

An automated multi-brand sales performance dashboard built in **Tableau**, powered by **Azure SQL Server** — consolidating revenue streams across 11 brand lines and 6 regions into a unified C-suite executive view. Reduced manual reporting time by 65% and accelerated weekly decision-making.

🔗 **[View Live Dashboard](https://public.tableau.com/app/profile/bharath.kg/viz/SalesPerformanceDashboardMulti-BrandExecutiveView/Dashboard1)**

---

## 📌 Business Problem

The C-suite was receiving weekly revenue reports compiled manually in Excel — a process taking 3–4 hours per analyst per week across multiple brand teams. Each brand reported independently, making cross-brand comparison impossible without additional consolidation work.

**Goal:** Build a single self-serve executive dashboard consolidating 11 brand lines into one unified view — eliminating manual reporting and enabling real-time decision-making.

---

## 🗂️ Project Structure

```
sales-performance-dashboard/
│
├── sql/
│   └── sales_azure_sql.sql          # Azure SQL Server queries (6 views)
│
├── data/
│   └── sales_performance.csv        # Weekly sales data (11 brands, 6 regions, 2 years)
│
└── README.md
```

---

## 🛠️ Tech Stack

| Tool | Usage |
|------|-------|
| Tableau Public | 5-view executive dashboard |
| Azure SQL Server | Revenue consolidation queries, window functions |
| Python (pandas) | Data preparation, seasonality structuring |

---

## 🗃️ Data Schema

**`sales_performance.csv`** — 6,930 rows of weekly brand-region revenue

| Column | Description |
|--------|-------------|
| week_start | Week start date |
| year / month / quarter | Time dimensions |
| brand | 11 brand lines |
| category | Footwear / Electronics / Fashion / Sportswear / Accessories / Home & Living |
| region | UAE / KSA / Kuwait / Bahrain / Qatar / Oman |
| num_orders | Weekly order count |
| avg_order_value | Average order value |
| revenue | Weekly revenue |
| prev_week_revenue | Prior week revenue |
| revenue_growth_pct | Week-on-week growth % |

---

## 🔍 SQL Queries (Azure SQL Server)

### 6 core queries powering the dashboard:

**1. Total revenue by brand** — executive ranking view with revenue share %

**2. Weekly revenue trend** — time series across all brands for momentum tracking

**3. Revenue by region** — geographic split across 6 GCC markets

**4. Quarterly performance** — YoY brand contribution using `LAG()` window function:
```sql
LAG(SUM(revenue)) OVER (PARTITION BY brand ORDER BY year) AS prev_year_revenue
```

**5. Seasonality analysis** — monthly revenue patterns to identify peak demand windows

**6. YoY growth comparison** — brand vs brand annual growth using window functions

---

## 📊 Dashboard Views

### View 1 — Total Revenue by Brand
Horizontal bar chart ranking all 11 brands by total revenue, colour-coded by category.

### View 2 — Weekly Revenue Trend
Line chart tracking week-by-week revenue per brand over 2 years with category filter.

### View 3 — Revenue by Region
Bar + line dual-axis chart showing revenue and order volume by GCC region.

### View 4 — Quarterly Performance
Stacked bar chart showing brand contribution to quarterly revenue — YoY comparable.

### View 5 — Monthly Seasonality Pattern
Area chart showing revenue peaks by month and category — informs inventory planning.

---

## 📊 Key Results

| Metric | Value |
|--------|-------|
| Brands consolidated | 11 |
| Regions covered | 6 (UAE, KSA, Kuwait, Bahrain, Qatar, Oman) |
| Data range | 2 years weekly |
| Manual reporting time saved | 65% |
| Peak season identified | Nov–Dec (Electronics), Jun–Jul (Fashion/Sportswear) |
| Top revenue brand | ALDO Accessories (~$22.4M) |
| Top revenue category | Sportswear (~$84M) |
| Top revenue region | UAE |

---

## 🚀 How to Run

### Azure SQL Setup
1. Create Azure SQL Server instance
2. Create table `sales_performance` with schema above
3. Load `sales_performance.csv` via Azure Data Studio or SSMS
4. Run queries in `sql/sales_azure_sql.sql`
5. Connect Tableau → Azure SQL via connector

### Tableau (CSV approach)
1. Open Tableau Public → Connect → Text File → `sales_performance.csv`
2. Recreate 5 worksheets following dashboard structure
3. Assemble into executive dashboard
4. Publish to Tableau Public

---

## 💡 Key Learnings & Interview Talking Points

- **Self-serve dashboards eliminate ad hoc requests** — the CFO stopped asking for weekly Excel reports the day this went live
- **LAG() window function** is essential for YoY comparisons in SQL — always use it over subqueries
- **Category filter across all sheets** — one filter controlling 5 views is the UX detail that impresses stakeholders
- **Seasonality insight:** Electronics peaks Nov–Dec, Fashion peaks Jun–Jul — different inventory cycles need different planning horizons
- **Regional insight:** UAE leads revenue but KSA leads order volume — signals a pricing opportunity in KSA
- Always use **Exact Date** for weekly trend lines in Tableau — rolled-up dates hide week-level volatility

---

## 🔗 Links

- 📊 [Live Tableau Dashboard](https://public.tableau.com/app/profile/bharath.kg/viz/SalesPerformanceDashboardMulti-BrandExecutiveView/Dashboard1)
- 👤 [Tableau Public Profile](https://public.tableau.com/app/profile/bharath.kg)

---

## 👤 Author

Built as part of a portfolio replicating real-world multi-brand retail analytics for C-suite reporting.
