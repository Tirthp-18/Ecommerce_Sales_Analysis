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
