Retail Sales Data Cleaning & Exploratory Analysis (PostgreSQL)

An end-to-end SQL data analytics project analyzing 2,000 retail point-of-sale transactions (2022–2023) across Clothing, Beauty, and Electronics to audit data quality, uncover demographic buying habits, rank top-performing customers, and evaluate store shift demand using PostgreSQL.

📌 Project Overview & Business Objective

Retail operations teams rely on clean transactional records to optimize inventory allocation, schedule store staff across peak shifts, and tailor promotions to core customer demographics. This project transforms raw transactional logs (retail_sales.csv) into actionable merchandising and operational insights by:
• Designing a structured PostgreSQL table schema and sanitizing incomplete transactional records
• Measuring category-level revenue contribution and high-value order frequency (> $1,000)
• Profiling customer demographics (gender split across categories and average buyer age)
• Identifying peak revenue months per year and order volume across store shifts (Morning, Afternoon, Evening)

🛠️ Tech Stack & PostgreSQL Techniques

• Database: PostgreSQL
• Schema Design & Data Hygiene (DDL/DML): CREATE TABLE, PRIMARY KEY constraints, IS NULL auditing, and DELETE sanitization.
• Advanced SQL Querying:
	• Window Functions & Subqueries: RANK() OVER (PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) to isolate the best-performing sales month for each year.
	• Common Table Expressions (CTEs) & Conditional Logic: WITH shift_table AS (...) paired with CASE WHEN hour bucketing (Morning, Afternoon, Evening) to analyze intraday staffing demand.
	• Date/Time & Numeric Aggregations: EXTRACT(YEAR/MONTH/HOUR FROM ...), TO_CHAR(), ROUND(...::numeric, 2), SUM(), AVG(), and COUNT(DISTINCT ...).


• Audited the raw 2,000-row dataset for missing values across critical financial and volume fields (quantiy, price_per_unit, cogs, total_sale) and removed 3 incomplete transactions (transactions_id 679, 746, 1225), leaving 1,997 clean records for analysis.

📊 Key Analytical Findings & Query Results


Business Metric / Dimension	Exact Result from Dataset	Strategic Takeaway
Total Valid Orders & Revenue
	1,997 orders generating $911,720 in total sales	Strong multi-year transactional baseline across 2022–2023.
Unique Customer Base
	155 unique customers (COUNT(DISTINCT customer_id))	High repeat purchase frequency (~12.9 orders per customer).
Category Revenue Breakdown
	Electronics: $313,810 | Clothing: $311,070 | Beauty: $286,840	Highly balanced revenue distribution across all three core product lines.
High-Value Transactions (> $1,000)
	306 orders exceeded $1,000 in basket size	Over 15.3% of all orders are high-ticket purchases.
Beauty Buyer Demographics
	Average age of 40.42 years (ROUND(AVG(age), 2))	Core Beauty shopper base sits in the mature 35–45 demographic.
Best Monthly Avg Sales by Year
	2022: July ($541.34 avg) | 2023: February ($535.53 avg)	Peak average order values occur mid-summer (2022) and late winter (2023).
Top 5 VIP Customers
	ID 3 ($38,440), ID 1 ($30,750), ID 5 ($30,405), ID 2 ($25,295), ID 4 ($25,160)	Top 5 VIPs alone contribute $150,050 (~16.5% of total store revenue).
Store Shift Order Volume
	Evening (>17:00): 1,062 | Morning (<12:00): 558 | Afternoon (12:00–17:00): 377	Over 53% of daily orders occur during the Evening shift.


💡 Strategic Business Recommendations

1. Reallocate Floor Staff to Evening Rush: Since 53.2% of transactions (1,062 orders) take place after 5:00 PM compared to just 18.9% in the afternoon, optimize shift rosters to maximize checkout and floor coverage during evening hours.
2. Protect Top-5 VIP Accounts: With Customers 1 through 5 generating 16.5% of total revenue, launch an exclusive VIP loyalty tier with early seasonal access and personalized bundles to prevent churn.
3. Boost Afternoon Traffic via Targeted Offers: Introduce afternoon happy-hour promotions (12:00 PM – 5:00 PM) in Beauty and Clothing to smooth intraday store utilization.

