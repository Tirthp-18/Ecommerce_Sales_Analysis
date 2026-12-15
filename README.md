# E-Commerce Sales & Order Performance Analysis

![Power BI Dashboard](dashboard_image.png)

## Project Overview
An end-to-end data analysis project examining **49,222 transactional e-commerce records** across 17 attributes using **Excel**, **MySQL**, and **Power BI**. The goal was to evaluate category revenue drivers, order return/cancellation rates, customer segment value, and discount effectiveness.

## Tools & Skills Used
* **Microsoft Excel:** Data inspection, duplicate removal, blank checks, and financial column validation (`Sales` vs. `OrderValue`).
* **MySQL:** Database creation, CSV ingestion, and analytical querying using aggregations, `CASE` statements, and `GROUP BY`Window Functions (`DENSE_RANK`), and Star Schema modeling (`Fact_Orders`, `Dim_Customers`).
* **Power BI & DAX:** Data modeling, custom DAX measures (`Completed Sales`, `Return Cancel Rate %`), and interactive executive dashboarding.

## Key Business Insights
* **Overall Revenue & Order Drop-Off:** Out of **49,222 total orders**, **45,276 were completed**, generating **3.16M** in revenue across **85,170 units sold** (Average Order Value: **69.86**). Roughly **8.02% of orders** were returned or cancelled.
* **Category Dominance:** **Electronics** generated **1.60M (50.6%)** of total completed revenue—over 3x higher than Accessories (**509.8K**), even though Accessories had slightly higher order volume.
* **Discount Effectiveness:** Full-price orders (`0%` discount) generated the highest revenue (**1.19M**). Increasing discounts up to `30%` did not increase basket size, which stayed flat at **1.87–1.90 items per order**.
* **Customer Segments:** **Regular** customers drove the largest share of overall completed revenue compared to New and VIP segments.

## Repository Contents
* `ecommerce_analysis.sql` — MySQL queries used for exploratory and business analysis.
* `ecommerce_dashboard.pbix` — Interactive Power BI report file.
* `dashboard_image.png` — Preview image of the final dashboard.
* `clean_final_data.csv` — Cleaned dataset used for SQL and Power BI modeling.
