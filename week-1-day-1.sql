CREATE TABLE sales (
id       INTEGER PRIMARY KEY,
product  TEXT,
region   TEXT,
amount   DECIMAL(10,2),
sale_date DATE,
quantity INTEGER,
discount DECIMAL(4,2)
  
iNSERT INTO sales (id,product,region,amount,sale_date,quantity,discount) VALUES 
(1,  'Laptop',     'North', 85000, '2026-01-15', 2, 0.05),
(2,  'Phone',      'South', 45000, '2026-02-20', 5, 0.10),
(3,  'Tablet',     'East',  32000, '2026-01-28', 3, 0.00),
(4,  'Laptop',     'West',  85000, '2026-03-10', 1, 0.15),
(5,  'Phone',      'North', 45000, '2026-02-05', 4, 0.05),
(6,  'Headphones', 'South',  8000, '2026-03-15',10, 0.00),
(7,  'Tablet',     'North', 32000, '2026-04-01', 2, 0.08),
(8,  'Laptop',     'East',  85000, '2026-01-20', 3, 0.10),
(9,  'Phone',      'West',  45000, '2026-04-18', 6, 0.00),
(10, 'Headphones', 'East',   8000, '2026-02-28', 8, 0.05),
(11, 'Tablet',     'South', 32000, '2026-03-22', 1, 0.12),
(12, 'Laptop',     'South', 85000, '2026-05-10', 2, NULL);
  
  SELECT * FROM sales
  SELECT * FROM sales WHERE region = 'North'
  Select * FROM sales WHERE amount = 8000
 
  SELECT * FRom sales where  product = 'Laptop'
  
  SELECT * FROM sales
WHERE product = 'Laptop'
AND region = 'North'
  
  
SELECT * FROM sales
WHERE product = 'Laptop'
OR product = 'Phone'

  
SELECT * FROM sales WHERE NOT product = 'Laptop'
  
  
SELECT * FROM sales
WHERE (product = 'Laptop' AND region = 'North')
OR (product = 'Phone' AND region = 'South')
  
  SELECT * FROM sales WHERE product LIKE 'L%'
  
  SELECT * FROM sales WHERE product IN ('Laptop', 'Phone')
  
  SELECT * FROM sales WHERE amount BETWEEN 30000 AND 50000
  
  SELECT * FROM sales WHERE discount IS NULL
  