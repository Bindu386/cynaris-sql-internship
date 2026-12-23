  CREATE TABLE Sales_data(
    id INTEGER PRIMARY KEY,
    product TEXT,
    category TEXT,
    region TEXT,
    quantity INTEGER,
    amount REAL,
    sale_date DATE
);
  INSERT INTO Sales_data VALUES
(1, 'Laptop', 'Electronics', 'North', 2, 50000, '2026-01-05'),
(2, 'Mobile', 'Electronics', 'South', 5, 15000, '2026-01-10'),
(3, 'Chair', 'Furniture', 'East', 4, 3000, '2026-01-15'),
(4, 'Table', 'Furniture', 'West', 2, 8000, '2026-02-05'),
(5, 'Laptop', 'Electronics', 'South', 3, 50000, '2026-02-12'),
(6, 'Mobile', 'Electronics', 'North', 4, 15000, '2026-02-18'),
(7, 'Chair', 'Furniture', 'West', 6, 3000, '2026-03-03'),
(8, 'Table', 'Furniture', 'East', 3, 8000, '2026-03-10'),
(9, 'Laptop', 'Electronics', 'North', 1, 50000, '2026-03-15'),
(10, 'Mobile', 'Electronics', 'South', 6, 15000, '2026-03-20');
 
 SELECT COUNT(*) AS total_sales FROM Sales_data;
  
 SELECT SUM(quantity) AS total_quantity FROM Sales_data; 
  
 SELECT SUM(quantity * amount) AS total_revenue FROM Sales_data;
  
 SELECT AVG(amount) AS average_amount FROM Sales_data;
  
  SELECT MAX(amount) AS highest_amount FROM Sales_data;
  
  SELECT MIN(amount) AS lowest_amount FROM Sales_data;
  
  SELECT region,SUM(quantity * amount) AS total_revenue FROM Sales_data
GROUP BY region;
  
  SELECT category, SUM(quantity) AS total_quantity FROM Sales_data
GROUP BY category;
  
  SELECT region,  SUM(quantity * amount) AS revenue FROM Sales_data GROUP BY region;
  
  SELECT category, SUM(quantity * amount) AS revenue FROM Sales_data GROUP BY category;
  
  SELECT
    strftime('%Y-%m', sale_date) AS sales_month,
    SUM(quantity * amount) AS monthly_revenue
FROM Sales_data
GROUP BY sales_month
ORDER BY sales_month;
  
  SELECT
    region,
    SUM(quantity * amount) AS total_revenue
FROM Sales_data
GROUP BY region
HAVING SUM(quantity * amount) > 100000;
  
  SELECT
    category,
    SUM(quantity) AS total_quantity
FROM Sales_data
GROUP BY category
HAVING SUM(quantity) > 10;
  
  SELECT
    id,
    product,
    region,
    quantity *  amount AS revenue,
    SUM(quantity * amount) OVER() AS total_revenue
FROM Sales_data;