-- ================================================
-- Practice 05 - Exercise 2
-- Advanced SQL Queries
-- ================================================

USE product_management;

-- Query 1: Get the 5 most expensive products
SELECT id, name, price, stock, category
FROM products
ORDER BY price DESC, id ASC
LIMIT 5;

-- Query 2: Search products by name
SELECT id, name, price, stock, category
FROM products
WHERE name LIKE '%phone%'
ORDER BY name ASC;

-- Query 3: Count products by category
SELECT
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category
ORDER BY total_products DESC, category ASC;

-- Query 4: Pagination with 10 products per page

-- Page 1
SELECT id, name, price, stock, category
FROM products
ORDER BY id ASC
LIMIT 10 OFFSET 0;

-- Page 2
SELECT id, name, price, stock, category
FROM products
ORDER BY id ASC
LIMIT 10 OFFSET 10;
