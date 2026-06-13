-- ADVANCED QUERIES
-- 1.Top 10 Customers by Revenue (Ranking)
SELECT *
FROM (
  SELECT order_id,
       SUM(amount) AS revenue,
       RANK() OVER(ORDER BY SUM(amount) DESC) AS rn
  FROM amazon_sales 
  GROUP BY order_id) t
WHERE rn<=10

-- 2.Top Product in Each Category
WITH proudct_by_categories AS (
SELECT 
	   category,
       sku,
       SUM(amount) AS top_revenue,
       ROW_NUMBER() OVER(PARTITION BY category ORDER BY SUM(amount) DESC) AS rn
FROM amazon_sales
GROUP BY category, sku
)
SELECT * 
FROM proudct_by_categories
WHERE rn=1

-- 3.Running Revenue Total
SELECT 
      order_date,
      SUM(amount) AS daily_revenue,
      SUM(SUM(amount)) OVER( ORDER BY order_date) AS running_revenue
FROM amazon_sales
GROUP BY order_date
ORDER BY order_date; 

-- 4. Monthly Revenue Ranking
SELECT 
     MONTH(order_date) AS month_no,
     SUM(amount) AS revenue,
     DENSE_RANK() OVER( ORDER BY SUM(amount) DESC) AS revenue_rank
FROM amazon_sales
GROUP BY MONTH(order_date); 

-- 5. Revenue Difference from Previous Month
WITH monthly_sales AS(
SELECT 
  MONTH(order_date) AS month_no,
  SUM(amount) AS revenue
FROM amazon_sales
GROUP BY MONTH(order_date)    
)   
SELECT 
  month_no,
  revenue,
  LAG(revenue,1,0) OVER( ORDER BY month_no) AS previous_month_revenue,   -- LAG(expression/column, offset(how many rows back to look), default_value(what to return if there is no previous row))
  revenue-LAG(revenue,1,0) OVER( ORDER BY month_no) AS revenue_difference
FROM monthly_sales; 

-- 6. State Revenue Contribution %
SELECT 
  ship_state,
  SUM(amount) AS state_revenue,
  SUM(SUM(amount)) OVER() AS total_revenue,
  ROUND(SUM(amount)*100/SUM(SUM(amount)) OVER(),2) AS state_revenue_contribution
FROM amazon_sales
GROUP BY ship_state
ORDER BY state_revenue DESC; 

-- 7. Category Revenue Share 
SELECT 
  category,
  SUM(amount) AS category_revenue,
  SUM(SUM(amount)) OVER() AS total_revenue,
  ROUND(SUM(amount)*100/SUM(SUM(amount)) OVER(),2) AS category_revenue_contribution
FROM amazon_sales
GROUP BY category
ORDER BY category_revenue DESC; 

-- 8. Detect Revenue Outliers
SELECT 
  order_id,
  amount,
  NTILE(4) OVER( ORDER BY amount DESC) AS revenue_quartiles
FROM amazon_sales  

-- 9. Top 5 Products per State
WITH state_products AS (
  SELECT 
   ship_state,  
   sku,
   SUM(amount) AS revenue,
   ROW_NUMBER() OVER (PARTITION BY ship_state ORDER BY SUM(amount) DESC) AS rank_number
   FROM amazon_sales
   GROUP BY ship_state,sku
)
SELECT *
FROM state_products
WHERE rank_number<=5;

-- 10. Monthly Growth Rate
WITH monthly_sales AS (
SELECT MONTH(order_date) AS month_no,
SUM(amount) AS revenue
FROM amazon_sales
GROUP BY MONTH(order_date)
)
SELECT 
 month_no,
 revenue,
 ROUND(
   (revenue-
     LAG(revenue,1,0) OVER (ORDER BY month_no))*100/ LAG(revenue,1,0) OVER(ORDER BY month_no)	
 ,2) AS growth_rate
 FROM monthly_sales






