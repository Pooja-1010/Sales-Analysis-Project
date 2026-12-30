CREATE DATABASE sales_analysis;

USE sales_analysis;

SHOW DATABASES;

SELECT *
FROM superstore
LIMIT 10;

-- Total rows
SELECT COUNT(*) AS total_orders
FROM superstore;

SELECT Region, COUNT(*) AS orders
FROM superstore
GROUP BY Region
ORDER BY orders DESC;

SELECT Category, COUNT(*) AS orders
FROM superstore
GROUP BY Category
ORDER BY orders DESC;

SELECT COUNT(*) AS total_orders,
       SUM(Quantity) AS total_quantity,
       ROUND(SUM(Gross * (1 - Discount)), 2) AS total_sales,
       ROUND(AVG(Gross * (1 - Discount)), 2) AS avg_order_value
FROM superstore;

-- 2. Monthly sales
SELECT MONTH(`Order Date`) AS month_no,
       ROUND(SUM(Gross * (1 - Discount)), 2) AS total_sales
FROM superstore
GROUP BY month_no
ORDER BY month_no;

SELECT Category,
       ROUND(SUM(Gross * (1 - Discount)), 2) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;

-- 4. Sales by region
SELECT Region,
       ROUND(SUM(Gross * (1 - Discount)), 2) AS total_sales
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;


-- 5. Top category in each region
SELECT Region, Category, total_sales
FROM (
    SELECT Region, Category,
           ROUND(SUM(Gross * (1 - Discount)), 2) AS total_sales,
           RANK() OVER (PARTITION BY Region
                        ORDER BY SUM(Gross * (1 - Discount)) DESC) AS rnk
    FROM superstore
    GROUP BY Region, Category
) AS ranked
WHERE rnk = 1;

SELECT MAX(`Order Date`) AS last_order_date
FROM superstore;


