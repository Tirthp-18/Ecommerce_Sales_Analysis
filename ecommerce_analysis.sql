USE ecommerce_project;

-- Check total imported rows
SELECT COUNT(*) AS total_rows FROM clean_final_data;

-- 1. Overall Business Summary (Completed Orders Only)
SELECT 
    COUNT(DISTINCT OrderID) AS total_orders,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(AVG(OrderValue), 2) AS avg_order_value
FROM clean_final_data
WHERE Status = 'Completed';

-- 2. Revenue & Return/Cancellation Rate by Category
SELECT 
    Category,
    COUNT(OrderID) AS total_orders,
    SUM(CASE WHEN Status = 'Completed' THEN Sales ELSE 0 END) AS completed_sales,
    ROUND(100.0 * SUM(CASE WHEN Status IN ('Returned', 'Cancelled') THEN 1 ELSE 0 END) / COUNT(*), 2) AS return_cancel_rate_pct
FROM clean_final_data
GROUP BY Category
ORDER BY completed_sales DESC;

-- 3. Customer Segment Performance (VIP vs Regular vs New)
SELECT 
    CustomerSegment,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(OrderID) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(AVG(Sales), 2) AS avg_spend_per_order
FROM clean_final_data
WHERE Status = 'Completed'
GROUP BY CustomerSegment
ORDER BY total_revenue DESC;

-- 4. Top 5 Cities by Completed Revenue
SELECT 
    City,
    COUNT(OrderID) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM clean_final_data
WHERE Status = 'Completed'
GROUP BY City
ORDER BY total_revenue DESC
LIMIT 5;

-- 5. Impact of Discount Levels on Order Volume & Revenue
SELECT 
    Discount,
    COUNT(OrderID) AS order_count,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(AVG(Quantity), 2) AS avg_items_per_order
FROM clean_final_data
WHERE Status = 'Completed'
GROUP BY Discount
ORDER BY Discount ASC;

 -- 6. Top 3 Cities by Completed Revenue inside Each Category
WITH CityCategorySales AS (
    SELECT 
        Category,
        City,
        ROUND(SUM(Sales), 2) AS total_revenue,
        DENSE_RANK() OVER (PARTITION BY Category ORDER BY SUM(Sales) DESC) AS rnk
    FROM clean_final_data
    WHERE Status = 'Completed'
    GROUP BY Category, City
)
SELECT Category, City, total_revenue, rnk
FROM CityCategorySales
WHERE rnk <= 3;

-- 7. Build Dimension & Fact Tables from clean_final_data
DROP TABLE IF EXISTS Fact_Orders;
DROP TABLE IF EXISTS Dim_Customers;

CREATE TABLE Dim_Customers AS
SELECT 
    CustomerID,
    MAX(CustomerSegment) AS CustomerSegment,
    MAX(City) AS City
FROM clean_final_data
GROUP BY CustomerID;

ALTER TABLE Dim_Customers ADD PRIMARY KEY (CustomerID);

CREATE TABLE Fact_Orders AS
SELECT 
    OrderID,
    CustomerID,
    Category,
    Status,
    Quantity,
    Discount,
    Sales,
    OrderValue
FROM clean_final_data;

-- 8. High-Value VIP Customers Using Star Schema JOIN
SELECT 
    d.CustomerID,
    d.City,
    COUNT(f.OrderID) AS completed_orders,
    ROUND(SUM(f.Sales), 2) AS total_spent
FROM Fact_Orders f
JOIN Dim_Customers d ON f.CustomerID = d.CustomerID
WHERE f.Status = 'Completed' AND d.CustomerSegment = 'VIP'
GROUP BY d.CustomerID, d.City
HAVING COUNT(f.OrderID) >= 2
ORDER BY total_spent DESC;
