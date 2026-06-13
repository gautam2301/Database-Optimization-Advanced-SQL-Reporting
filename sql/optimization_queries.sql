-- OPTIMIZATION QUERIES
 -- Query 1: Check Query Performance Before Index
 EXPLAIN
SELECT *
FROM amazon_sales
WHERE ship_state = 'MAHARASHTRA';

-- Query 2: Create State Index
CREATE INDEX idx_ship_state
ON amazon_sales(ship_state)

-- Query 3: Category Index
CREATE INDEX idx_category
ON amazon_sales(category)

EXPLAIN
SELECT *
FROM amazon_sales
WHERE category = 'Set';

-- Query 4: Date Index
CREATE INDEX idx_date
ON amazon_sales(order_date)

EXPLAIN
SELECT *
FROM amazon_sales
WHERE order_date BETWEEN
'2022-04-01'
AND
'2022-05-01';

-- Query 5: Composite Index
CREATE INDEX idx_state_category
ON amazon_sales(ship_state, category);

EXPLAIN
SELECT
    ship_state,
    category,
    SUM(amount)
FROM amazon_sales
GROUP BY ship_state, category;

-- Query 6: SKU Index
CREATE INDEX idx_sku
ON amazon_sales(sku);

EXPLAIN
SELECT *
FROM amazon_sales
WHERE sku =
'SET389-KR-NP-S';
