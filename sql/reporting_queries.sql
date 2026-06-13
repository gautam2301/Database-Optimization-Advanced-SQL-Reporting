-- BUSINESS REPORTING QUERIES
-- 1.Overall Business Summary
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS avg_order_value
FROM amazon_sales;   

-- 2.Order Status Distribution
SELECT
    status,
    COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY status
ORDER BY total_orders DESC;

-- 3.Revenue by Category
SELECT
    category,
    ROUND(SUM(amount),2) AS revenue
FROM amazon_sales
GROUP BY category
ORDER BY revenue DESC;

-- 4.Top 10 States by Revenue
SELECT
    ship_state,
    ROUND(SUM(amount),2) AS revenue
FROM amazon_sales
GROUP BY ship_state
ORDER BY revenue DESC
LIMIT 10;

-- 5.Top 10 Selling Products (SKU)
SELECT
    sku,
    SUM(qty) AS units_sold
FROM amazon_sales
GROUP BY sku
ORDER BY units_sold DESC
LIMIT 10;
