-- ================================================
-- Practice 07 - Additional Practice
-- Views, Indexes and HAVING
-- ================================================

USE sales_practice07;


-- ================================================
-- PART 1: CREATE AND USE VIEWS
-- ================================================

-- View 1: Order details with customer information

CREATE OR REPLACE VIEW vw_order_details AS

SELECT
    o.id AS order_id,
    c.name AS customer_name,
    p.name AS product_name,
    o.order_date,
    o.status,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS subtotal

FROM orders AS o

INNER JOIN customers AS c
    ON o.customer_id = c.id

INNER JOIN order_items AS oi
    ON o.id = oi.order_id

INNER JOIN products AS p
    ON oi.product_id = p.id;


-- Display order details using the view

SELECT *
FROM vw_order_details
ORDER BY order_id, product_name;


-- View 2: Revenue by category

CREATE OR REPLACE VIEW vw_category_revenue AS

SELECT
    c.id AS category_id,
    c.name AS category_name,

    COALESCE(
        SUM(
            CASE
                WHEN o.status IN (
                    'Paid', 'Shipped', 'Delivered'
                )
                THEN oi.quantity * oi.unit_price
                ELSE 0
            END
        ), 0
    ) AS total_revenue

FROM categories AS c

LEFT JOIN products AS p
    ON c.id = p.category_id

LEFT JOIN order_items AS oi
    ON p.id = oi.product_id

LEFT JOIN orders AS o
    ON oi.order_id = o.id

GROUP BY c.id, c.name;


-- Display category revenue using the view

SELECT *
FROM vw_category_revenue
ORDER BY total_revenue DESC, category_id;


-- Calculate total sales revenue

SELECT
    SUM(total_revenue) AS total_sales_revenue
FROM vw_category_revenue;


-- ================================================
-- PART 2: GROUP BY AND HAVING
-- ================================================

-- Find categories containing at least 2 products

SELECT
    c.name AS category_name,
    COUNT(p.id) AS total_products

FROM categories AS c

LEFT JOIN products AS p
    ON c.id = p.category_id

GROUP BY c.id, c.name

HAVING COUNT(p.id) >= 2

ORDER BY total_products DESC, c.id;


-- Find customers spending more than 500

SELECT
    c.name AS customer_name,

    SUM(oi.quantity * oi.unit_price)
        AS total_spending

FROM customers AS c

INNER JOIN orders AS o
    ON c.id = o.customer_id

INNER JOIN order_items AS oi
    ON o.id = oi.order_id

WHERE o.status IN (
    'Paid', 'Shipped', 'Delivered'
)

GROUP BY c.id, c.name

HAVING SUM(oi.quantity * oi.unit_price) > 500

ORDER BY total_spending DESC, c.id;


-- ================================================
-- PART 3: CREATE AND USE INDEXES
-- ================================================

-- Index for product name searches

CREATE INDEX idx_product_name
ON products(name);


-- Index for order date searches

CREATE INDEX idx_order_date
ON orders(order_date);


-- Composite index for order status and date

CREATE INDEX idx_order_status_date
ON orders(status, order_date);


-- Display indexes

SHOW INDEX FROM products;

SHOW INDEX FROM orders;


-- Search products using a prefix condition

SELECT *
FROM products
WHERE name LIKE 'Smart%';


-- Analyze query execution plan

EXPLAIN
SELECT *
FROM products
WHERE name LIKE 'Smart%';


-- Search orders by status and date

EXPLAIN
SELECT *
FROM orders
WHERE status = 'Delivered'
    AND order_date >= '2026-12-01'
    AND order_date < '2027-01-01';
