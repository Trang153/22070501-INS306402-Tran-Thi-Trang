-- ================================================
-- Practice 07 - Exercise 2
-- Reporting and Statistics
-- ================================================

USE sales_practice07;

-- Query 1:
-- Calculate revenue by category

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

GROUP BY c.id, c.name
ORDER BY total_revenue DESC, c.id;


-- Query 2:
-- Get the top 5 customers by total spending

SELECT
    c.id AS customer_id,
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

HAVING SUM(oi.quantity * oi.unit_price) > 0

ORDER BY total_spending DESC, c.id

LIMIT 5;


-- Query 3:
-- Get products that have never been sold

SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.price,
    p.stock
FROM products AS p

WHERE NOT EXISTS (
    SELECT 1
    FROM order_items AS oi

    INNER JOIN orders AS o
        ON oi.order_id = o.id

    WHERE oi.product_id = p.id
        AND o.status IN (
            'Paid', 'Shipped', 'Delivered'
        )
)

ORDER BY p.id;
