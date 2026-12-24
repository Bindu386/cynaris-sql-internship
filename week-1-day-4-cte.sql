CREATE TABLE IF NOT EXISTS sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount REAL
);

-- Insert sample records
INSERT INTO sales (id, product, region, amount) VALUES
(1, 'Laptop', 'North', 50000),
(2, 'Mobile', 'North', 30000),
(3, 'Tablet', 'North', 20000),
(4, 'Laptop', 'South', 60000),
(5, 'Mobile', 'South', 25000),
(6, 'Tablet', 'South', 15000),
(7, 'Laptop', 'East', 40000),
(8, 'Mobile', 'East', 35000),
(9, 'Tablet', 'East', 10000),
(10, 'Laptop', 'West', 70000),
(11, 'Mobile', 'West', 20000),
(12, 'Tablet', 'West', 30000);


-- TASK 1: NON-CORRELATED SUBQUERY
-- Find sales above average sales amount

SELECT *
FROM sales
WHERE amount > (
    SELECT AVG(amount)
    FROM sales
);
  -- Task 2: Find the top-selling product in each region

SELECT
    s.region,
    s.product,
    SUM(s.amount) AS total_sales
FROM sales AS s
GROUP BY s.region, s.product
HAVING SUM(s.amount) = (
    SELECT MAX(product_total)
    FROM (
        SELECT SUM(s2.amount) AS product_total
        FROM sales AS s2
        WHERE s2.region = s.region
        GROUP BY s2.product
    ) AS regional_totals
);

-- Task 3: Use CTE to find regions with above-average sales

WITH region_sales AS (
    SELECT
        region,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
)
SELECT
    region,
    total_sales
FROM region_sales
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM region_sales
);

-- Task 4: Chain two CTEs using WITH

WITH region_sales AS (
    SELECT
        region,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
),
average_sales AS (
    SELECT
        AVG(total_sales) AS avg_sales
    FROM region_sales
)
SELECT
    rs.region,
    rs.total_sales,
    av.avg_sales
FROM region_sales AS rs
CROSS JOIN average_sales AS av
WHERE rs.total_sales > av.avg_sales;
  
  