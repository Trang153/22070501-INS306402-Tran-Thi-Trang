-- ================================================
-- Practice 04 - Exercise 2
-- Online Shop Database
-- ================================================

CREATE DATABASE IF NOT EXISTS shop_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE shop_db;

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB;

-- Create products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_product_price
        CHECK (price > 0),

    CONSTRAINT chk_product_stock
        CHECK (stock >= 0),

    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Insert sample categories
INSERT INTO categories (id, name, description)
VALUES
    (1, 'Electronics', 'Electronic devices and accessories'),
    (2, 'Fashion', 'Clothing and fashion accessories'),
    (3, 'Stationery', 'Office and school supplies');

-- Insert sample products (prices in VND)
INSERT INTO products (name, price, stock, category_id)
VALUES
    ('Wireless Mouse', 250000, 30, 1),
    ('Mechanical Keyboard', 850000, 15, 1),
    ('Cotton T-shirt', 150000, 50, 2),
    ('Canvas Tote Bag', 120000, 25, 2),
    ('Notebook', 35000, 100, 3),
    ('Ballpoint Pen', 10000, 200, 3);

-- Display all categories
SELECT * FROM categories;

-- Display all products
SELECT * FROM products;

-- Display products with their category names
SELECT
    p.id,
    p.name AS product_name,
    p.price,
    p.stock,
    c.name AS category_name
FROM products AS p
JOIN categories AS c
    ON p.category_id = c.id
ORDER BY p.id;
