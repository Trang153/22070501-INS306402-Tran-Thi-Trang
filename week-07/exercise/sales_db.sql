-- ================================================
-- Student Name: Tran Thi Trang
-- Student ID: 22070501
-- Assignment: INS306402 - Practice 07
-- Sales Database Setup
-- ================================================

CREATE DATABASE IF NOT EXISTS sales_practice07
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE sales_practice07;

-- 1. Create customers table
CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20)
) ENGINE=InnoDB;

-- 2. Create categories table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB;

-- 3. Create products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category_id INT NOT NULL,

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

-- 4. Create orders table
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    status ENUM(
        'Pending',
        'Paid',
        'Shipped',
        'Delivered',
        'Cancelled'
    ) NOT NULL DEFAULT 'Pending',

    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Create order_items table
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,

    CONSTRAINT uq_order_product
        UNIQUE (order_id, product_id),

    CONSTRAINT chk_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_unit_price
        CHECK (unit_price > 0),

    CONSTRAINT fk_item_order
        FOREIGN KEY (order_id)
        REFERENCES orders(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_item_product
        FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- ================================================
-- INSERT SAMPLE DATA
-- ================================================

-- Insert customers
INSERT INTO customers (id, name, email)
VALUES
    (1, 'Alice', 'alice@example.com'),
    (2, 'Bob', 'bob@example.com'),
    (3, 'Charlie', 'charlie@example.com'),
    (4, 'David', 'david@example.com'),
    (5, 'Emma', 'emma@example.com'),
    (6, 'Frank', 'frank@example.com');

-- Insert categories
INSERT INTO categories (id, name, description)
VALUES
    (1, 'Electronics', 'Electronic devices'),
    (2, 'Fashion', 'Clothing and accessories'),
    (3, 'Books', 'Educational and general books'),
    (4, 'Home Appliances', 'Household products'),
    (5, 'Sports', 'Sports equipment');

-- Insert products
INSERT INTO products
    (id, name, price, stock, category_id)
VALUES
    (1, 'Laptop', 800.00, 15, 1),
    (2, 'Smartphone', 500.00, 20, 1),
    (3, 'Headphones', 100.00, 30, 1),
    (4, 'T-shirt', 25.00, 50, 2),
    (5, 'Jeans', 50.00, 25, 2),
    (6, 'SQL Book', 40.00, 20, 3),
    (7, 'PHP Book', 35.00, 15, 3),
    (8, 'Blender', 120.00, 10, 4),
    (9, 'Electric Kettle', 60.00, 12, 4),
    (10, 'Smartwatch', 150.00, 8, 1);

-- Insert orders
INSERT INTO orders
    (id, customer_id, order_date, status)
VALUES
    (1, 1, '2026-12-01 09:00:00', 'Delivered'),
    (2, 2, '2026-12-02 10:00:00', 'Paid'),
    (3, 3, '2026-12-03 11:00:00', 'Delivered'),
    (4, 1, '2026-12-04 14:00:00', 'Shipped'),
    (5, 4, '2026-12-05 15:00:00', 'Delivered'),
    (6, 5, '2026-12-06 16:00:00', 'Paid'),
    (7, 2, '2026-12-07 09:30:00', 'Cancelled'),
    (8, 3, '2026-12-08 10:30:00', 'Pending');

-- Insert order items
INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 800.00),
    (1, 3, 2, 100.00),

    (2, 2, 1, 500.00),
    (2, 4, 2, 25.00),

    (3, 5, 2, 50.00),
    (3, 6, 1, 40.00),

    (4, 8, 1, 120.00),
    (4, 7, 2, 35.00),

    (5, 2, 1, 500.00),
    (5, 3, 1, 100.00),

    (6, 4, 3, 25.00),
    (6, 6, 2, 40.00),

    (7, 9, 1, 60.00),

    (8, 10, 1, 150.00);

-- Verify database tables
SHOW TABLES;
