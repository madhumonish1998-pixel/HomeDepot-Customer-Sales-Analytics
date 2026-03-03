-- 1. Total Revenue
SELECT SUM(sales_amount) AS Total_Revenue
FROM sales;

-- 2. Profit Percentage
SELECT 
    (SUM(profit) / SUM(sales_amount)) * 100 AS Profit_Percentage
FROM sales;

-- 3. Monthly Revenue Trend
SELECT 
    EXTRACT(MONTH FROM order_date) AS Month,
    SUM(sales_amount) AS Monthly_Revenue
FROM sales
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY Month;

-- 4. Top 5 Customers by Revenue
SELECT 
    customer_name,
    SUM(sales_amount) AS Revenue
FROM sales
GROUP BY customer_name
ORDER BY Revenue DESC
LIMIT 5;

-- 5. Revenue by Category
SELECT 
    category,
    SUM(sales_amount) AS Category_Revenue,
    SUM(profit) AS Category_Profit
FROM sales
GROUP BY category;

-- 6. Repeat Customer Rate
SELECT 
    COUNT(DISTINCT customer_id) AS Total_Customers,
    COUNT(DISTINCT CASE WHEN order_count > 1 THEN customer_id END) AS Repeat_Customers
FROM (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM sales
    GROUP BY customer_id
) t;

-- 7. SLA Compliance %
SELECT 
    (COUNT(CASE WHEN delivery_days <= 3 THEN 1 END) * 100.0 / COUNT(*)) 
    AS SLA_Percentage
FROM sales;

-- 8. Year-over-Year Growth
SELECT 
    EXTRACT(YEAR FROM order_date) AS Year,
    SUM(sales_amount) AS Yearly_Revenue
FROM sales
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY Year;
