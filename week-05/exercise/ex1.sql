-- ================================================
-- Practice 05 - Exercise 1
-- Basic CRUD Operations
-- ================================================

CREATE DATABASE IF NOT EXISTS product_management
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE product_management;

-- 1. Create products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category VARCHAR(100) NOT NULL,

    CONSTRAINT chk_price CHECK (price > 0),
    CONSTRAINT chk_stock CHECK (stock >= 0)
) ENGINE=InnoDB;

-- 2. Insert 10 products
INSERT INTO products (name, price, stock, category)
VALUES
    ('Laptop', 850.00, 15, 'Electronics'),
    ('Smartphone', 650.00, 8, 'Electronics'),
    ('Tablet', 350.00, 12, 'Electronics'),
    ('Headphones', 120.00, 5, 'Electronics'),
    ('Keyboard', 75.00, 20, 'Accessories'),
    ('Mouse', 35.00, 30, 'Accessories'),
    ('Backpack', 95.00, 7, 'Fashion'),
    ('T-shirt', 25.00, 50, 'Fashion'),
    ('Notebook', 10.00, 0, 'Stationery'),
    ('Office Chair', 180.00, 4, 'Furniture');

-- Display all products
SELECT * FROM products;

-- 3. Select products with price greater than 100
SELECT id, name, price, stock, category
FROM products
WHERE price > 100
ORDER BY price DESC;

-- 4. Update the price of Headphones
UPDATE products
SET price = 150.00
WHERE id = 4 AND name = 'Headphones';

-- Verify the updated product
SELECT id, name, price
FROM products
WHERE id = 4;

-- 5. Delete out-of-stock products
DELETE FROM products
WHERE stock = 0;

-- Display remaining products
SELECT * FROM products
ORDER BY id;
