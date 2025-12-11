# 📊 Regional Sales Dashboard & Analysis (SQL + Power BI)

##  Project Overview
Analyzed a dataset of **25,000 sales records** to track regional performance and product trends. Used **MySQL** to clean and join data from multiple tables and identified a critical post-festival sales drop in the South region.

##  Technologies
* **SQL (MySQL):** CTEs, Joins, Data Cleaning (TRIM), Aggregation.
* **Python:** Data Generation script.
* **Power BI:** (Optional: Dashboarding & Visualization).

##  Key Insights
1.  **South Region Anomaly:** Detected a significant revenue drop (**~14%**) immediately following the October festival season.
2.  **Top Performers:** Identified "Electronics" as the leading category across all 5 regions.
3.  **Data Quality Fix:** Resolved "Invisible Character" bugs (`\r`) in the raw CSV data using SQL `TRIM()` functions.

##  Files
* `analysis.sql`: The SQL queries used to extract insights.
* `generate_data.py`: Python script used to simulate the retail dataset.
* `sales.csv`: Raw sales data sample.