Task 6 – Revenue Analysis (SQL)
Objective
Perform SQL-based revenue analysis to identify top-performing months, calculate monthly average order values, and track cumulative revenue growth.
This task is part of the Data Analyst Internship.

Dataset
Name: Sales/Orders Dataset
Source: Provided as part of the internship project dataset
Rows: Depends on provided dataset
Columns: Includes order date, revenue, order value, and related fields

🛠 Tools & Technologies Used
MySQL / SQL-based Database

SQL Query Editor (e.g., MySQL Workbench, phpMyAdmin, or equivalent)

CSV Export for results

Steps Performed
Top 3 Months by Revenue

Queried total revenue per month

Ranked months by total revenue in descending order

Retrieved only the top 3 months

Monthly Average Order Value

Grouped data by month

Calculated the average order value per month

Cumulative Revenue

Ordered data by month

Applied a cumulative sum to track revenue growth over time

Export Results

Saved combined query outputs into Task-6-Result.csv

Captured individual query outputs as screenshots

Outputs
1. Top 3 Months by Revenue
Screenshot: screenshots/top_3_months_revenue.png

2. Monthly Average Order Value
Screenshot: screenshots/monthly_avg_order_value.png

3. Cumulative Revenue
Screenshot: screenshots/cumulative_revenue.png

Task-6/
│
├── Task-6.sql               # Contains all three SQL queries
├── Task-6-Result.csv        # Combined results from all queries
├── screenshots/             # Individual query result screenshots
│   ├── top_3_months_revenue.png
│   ├── monthly_avg_order_value.png
│   └── cumulative_revenue.png
└── README.md                # This documentation file


Insights & Findings
The top 3 months contribute a significant percentage of the overall revenue.

Average order value fluctuates across months, indicating possible seasonal trends.

Cumulative revenue analysis shows steady growth, with notable spikes during high-performing months.
