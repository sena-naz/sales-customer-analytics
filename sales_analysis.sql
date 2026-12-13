-- SALES & CUSTOMER ANALYTICS PROJECT
-- Author: Sena Naz Benli
-- Database: SQLite
-- Dataset: 1,000 synthetic sales records
-- Tools: Microsoft Excel and SQL


-- 1. Dataset Validation

SELECT COUNT(*) AS total_orders
FROM Sales_Data;


-- 2. Key Performance Indicators (KPIs)

SELECT
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    SUM(quantity) AS units_sold,
    ROUND(SUM(profit) * 100.0 / SUM(revenue), 2) AS profit_margin
FROM Sales_Data;


-- 3. Regional Sales Analysis

SELECT
    region,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit
FROM Sales_Data
GROUP BY region
ORDER BY total_revenue DESC;


-- 4. Category Sales Analysis

SELECT
    category,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit
FROM Sales_Data
GROUP BY category
ORDER BY total_revenue DESC;


-- 5. Monthly Sales Analysis

SELECT
    month,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM Sales_Data
GROUP BY month
ORDER BY month ASC;


-- 6. Top 10 Customers by Revenue

SELECT
    customer_id,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM Sales_Data
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 7. Customer Segmentation
-- Spending thresholds are defined for this sample project.

SELECT
    customer_id,
    SUM(revenue) AS total_spending,
    COUNT(*) AS total_orders,
    CASE
        WHEN SUM(revenue) >= 30000 THEN 'High Value'
        WHEN SUM(revenue) >= 15000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM Sales_Data
GROUP BY customer_id
ORDER BY total_spending DESC;


-- 8. Customer Segment Performance

WITH customer_segments AS (
    SELECT
        customer_id,
        SUM(revenue) AS total_spending,
        CASE
            WHEN SUM(revenue) >= 30000 THEN 'High Value'
            WHEN SUM(revenue) >= 15000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_segment
    FROM Sales_Data
    GROUP BY customer_id
)
SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    SUM(total_spending) AS total_revenue,
    ROUND(AVG(total_spending), 2) AS average_spending
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_revenue DESC;


-- 9. Customer Loyalty and Repeat Purchase Analysis

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS total_orders
    FROM Sales_Data
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders = 1 THEN 1 ELSE 0 END)
        AS one_time_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS repeat_customer_rate
FROM customer_orders;


-- 10. Product Performance Analysis

SELECT
    product,
    category,
    SUM(quantity) AS units_sold,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 / SUM(revenue), 2
    ) AS profit_margin
FROM Sales_Data
GROUP BY product, category
ORDER BY total_revenue DESC
LIMIT 10;