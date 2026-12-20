-- ================================================
-- Practice 07 - Exercise 1
-- JOIN Queries
-- ================================================

USE sales_practice07;

-- Query 1:
-- Get the list of orders with customer information

SELECT
    o.id AS order_id,
    c.name AS customer_name,
    c.email,
    o.order_date,
    o.status
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.id
ORDER BY o.id;


-- Query 2:
-- Get products with category name

SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.price,
    p.stock,
    c.name AS category_name
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.id
ORDER BY p.id;


-- Query 3:
-- Get categories that have no products

SELECT
    c.id AS category_id,
    c.name AS category_name
FROM categories AS c
LEFT JOIN products AS p
    ON c.id = p.category_id
WHERE p.id IS NULL
ORDER BY c.id;
