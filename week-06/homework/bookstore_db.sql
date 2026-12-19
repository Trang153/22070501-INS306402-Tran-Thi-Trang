/*
 * Student: Tran Thi Trang
 * Student ID: 22070501
 * Assignment: INS306402 - Homework 06
 * Date: 2026-12-19
 * Online Bookstore Database
 *
 * Normalization:
 * 1NF: Each column holds a single value; authors and categories are
 *      represented by separate rows in junction tables.
 * 2NF: Junction tables use composite keys and contain no attributes
 *      dependent on only one part of the key. Order quantities and
 *      historical unit prices describe the complete order/book pair.
 * 3NF: Publisher, author, category and customer details are stored
 *      separately and referenced by foreign keys. Shipping address is
 *      an order-specific snapshot, not a copy of a customer dependency.
 *      Historical unit_price is independent of the current catalog price.
 *      The logical base facts are in 3NF. subtotal is a virtual generated
 *      value; total_amount is a deliberately stored derived aggregate
 *      required by the assignment, maintained by triggers on order_items.
 *      Applications must not manually edit total_amount.
 *
 * WARNING: Re-running this script replaces the bookstore_db database.
 */
DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bookstore_db;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    biography TEXT,
    nationality VARCHAR(80)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE publishers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    address VARCHAR(255),
    website VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_id INT DEFAULT NULL,
    FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(13) NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    publication_date DATE NOT NULL,
    publisher_id INT NOT NULL,
    FOREIGN KEY (publisher_id) REFERENCES publishers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_categories (
    book_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pending','Paid','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
    total_amount DECIMAL(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    shipping_address VARCHAR(255) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    book_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),
    subtotal DECIMAL(14,2) GENERATED ALWAYS AS (quantity * unit_price) VIRTUAL,
    UNIQUE (order_id, book_id),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    book_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Maintain the stored order total whenever a line item changes.
CREATE TRIGGER order_items_ai AFTER INSERT ON order_items FOR EACH ROW
UPDATE orders SET total_amount = total_amount + NEW.quantity * NEW.unit_price WHERE id = NEW.order_id;

CREATE TRIGGER order_items_ad AFTER DELETE ON order_items FOR EACH ROW
UPDATE orders SET total_amount = total_amount - OLD.quantity * OLD.unit_price WHERE id = OLD.order_id;

CREATE TRIGGER order_items_au AFTER UPDATE ON order_items FOR EACH ROW
UPDATE orders SET total_amount = total_amount
    - CASE WHEN id = OLD.order_id THEN OLD.quantity * OLD.unit_price ELSE 0 END
    + CASE WHEN id = NEW.order_id THEN NEW.quantity * NEW.unit_price ELSE 0 END
WHERE id IN (OLD.order_id, NEW.order_id);

-- Fictional demonstration data; prices are in USD.
INSERT INTO authors (full_name, biography, nationality) VALUES
('Alice Morgan','Writes contemporary fiction.','British'),
('Daniel Park','Writes technology guides.','Canadian'),
('Maya Chen','Researches data science.','American'),
('Oliver Reed','Writes historical fiction.','British'),
('Lina Nguyen','Writes personal development books.','Vietnamese'),
('Sofia Rivera','Writes science fiction.','Spanish');

INSERT INTO publishers (name,address,website) VALUES
('Maple Press','10 Sample Avenue, Toronto','https://maple.example'),
('Blue Oak Books','20 Sample Street, London','https://blueoak.example'),
('Lotus Publishing','30 Sample Road, Hanoi','https://lotus.example'),
('Horizon House','40 Sample Lane, Madrid','https://horizon.example');

INSERT INTO categories (id,name,description,parent_id) VALUES
(1,'Fiction','Imaginary stories',NULL),
(2,'Technology','Computing and technology',NULL),
(3,'Self Development','Personal growth',NULL),
(4,'Science Fiction','Speculative science stories',1),
(5,'Data Science','Data analysis and modeling',2);

INSERT INTO books (title,isbn,price,stock,publication_date,publisher_id) VALUES
('The Quiet Garden','9780000000019',12.50,30,'2022-03-10',2),
('Learning SQL','9780000000026',25.00,40,'2024-05-15',1),
('Practical Data Science','9780000000033',32.00,18,'2025-02-20',1),
('Letters from Yesterday','9780000000040',15.00,25,'2021-08-12',2),
('Small Steps Forward','9780000000057',18.00,50,'2023-06-01',3),
('Beyond the Stars','9780000000064',20.00,12,'2024-09-05',4),
('Web Development Basics','9780000000071',22.00,35,'2025-01-18',3),
('The Last Orbit','9780000000088',16.50,0,'2025-11-10',4);

INSERT INTO book_authors VALUES (1,1),(2,2),(2,3),(3,3),(4,4),(5,5),(6,6),(7,2),(7,5),(8,6),(8,1);
INSERT INTO book_categories VALUES (1,1),(2,2),(2,5),(3,2),(3,5),(4,1),(5,3),(6,1),(6,4),(7,2),(8,1),(8,4);

-- Disabled placeholder hashes: no usable credentials or real customer data.
INSERT INTO customers (full_name,email,password_hash,address) VALUES
('Demo Customer A','customer.a@example.com','!disabled-demo-a','1 Sample Street, Hanoi'),
('Demo Customer B','customer.b@example.com','!disabled-demo-b','2 Sample Street, Hanoi'),
('Demo Customer C','customer.c@example.com','!disabled-demo-c','3 Sample Street, Hanoi'),
('Demo Customer D','customer.d@example.com','!disabled-demo-d','4 Sample Street, Hanoi'),
('Demo Customer E','customer.e@example.com','!disabled-demo-e','5 Sample Street, Hanoi');

INSERT INTO orders (customer_id,order_date,status,shipping_address) VALUES
(1,'2026-10-01 09:00:00','Delivered','1 Sample Street, Hanoi'),
(2,'2026-10-05 10:30:00','Delivered','2 Sample Street, Hanoi'),
(3,'2026-10-10 14:00:00','Delivered','3 Sample Street, Hanoi'),
(4,'2026-10-15 15:20:00','Shipped','4 Sample Street, Hanoi'),
(5,'2026-10-20 11:00:00','Paid','5 Sample Street, Hanoi'),
(1,'2026-11-01 08:45:00','Pending','6 Sample Street, Hanoi');

INSERT INTO order_items (order_id,book_id,quantity,unit_price) VALUES
(1,1,2,12.50),(1,2,1,25.00),(1,5,1,18.00),
(2,2,1,25.00),(2,3,1,32.00),(2,7,1,22.00),
(3,4,1,15.00),(3,6,2,20.00),(3,8,1,16.50),
(4,1,1,12.50),(4,7,2,22.00),
(5,3,1,32.00),(5,5,2,18.00),
(6,6,1,20.00),(6,7,1,22.00);

INSERT INTO reviews (customer_id,book_id,rating,comment,review_date) VALUES
(1,1,5,'A pleasant story.','2026-10-08 10:00:00'),
(1,2,5,'Clear SQL examples.','2026-10-09 10:00:00'),
(1,5,4,'Useful daily advice.','2026-10-10 10:00:00'),
(2,2,4,'Good for beginners.','2026-10-12 10:00:00'),
(2,3,5,'Excellent practical exercises.','2026-10-13 10:00:00'),
(2,7,4,'Easy to follow.','2026-10-14 10:00:00'),
(3,4,4,'Interesting characters.','2026-10-17 10:00:00'),
(3,6,5,'Creative world building.','2026-10-18 10:00:00'),
(3,8,3,'An enjoyable but slow story.','2026-10-19 10:00:00'),
(4,1,4,'Beautiful writing.','2026-10-25 10:00:00');
