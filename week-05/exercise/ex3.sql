-- ================================================
-- Practice 05 - Exercise 3
-- Product Inventory Reporting
-- ================================================

USE product_management;

-- Report 1: Total number of products
SELECT
    COUNT(*) AS total_products
FROM products;

-- Report 2: Total inventory value
SELECT
    COALESCE(SUM(price * stock), 0)
        AS total_inventory_value
FROM products;

-- Report 3: Products that are almost out of stock
SELECT
    id,
    name,
    price,
    stock,
    category
FROM products
WHERE stock < 10
ORDER BY stock ASC, id ASC;

-- Report 4: Rank products by price
SELECT
    RANK() OVER (ORDER BY price DESC) AS price_rank,
    id,
    name,
    price,
    stock,
    category
FROM products
ORDER BY price_rank ASC, id ASC;
