Entities and attributes
authors
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
full_name	VARCHAR(150) NOT NULL	—
biography	TEXT	—
nationality	VARCHAR(80)	—
publishers
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
name	VARCHAR(150) NOT NULL UNIQUE	—
address	VARCHAR(255)	—
website	VARCHAR(255)	—
categories
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
name	VARCHAR(100) NOT NULL UNIQUE	—
description	TEXT	—
parent_id	INT DEFAULT NULL	FK → categories.id
books
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
title	VARCHAR(200) NOT NULL	—
isbn	VARCHAR(13) NOT NULL UNIQUE	—
price	DECIMAL(10,2) NOT NULL CHECK (price > 0)	—
stock	INT NOT NULL DEFAULT 0 CHECK (stock >= 0)	—
publication_date	DATE NOT NULL	—
publisher_id	INT NOT NULL	FK → publishers.id
book_authors
Attribute	Data type / constraints	Key
book_id	INT NOT NULL	PK, FK → books.id
author_id	INT NOT NULL	PK, FK → authors.id
book_categories
Attribute	Data type / constraints	Key
book_id	INT NOT NULL	PK, FK → books.id
category_id	INT NOT NULL	PK, FK → categories.id
customers
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
full_name	VARCHAR(150) NOT NULL	—
email	VARCHAR(150) NOT NULL UNIQUE	—
password_hash	VARCHAR(255) NOT NULL	—
address	VARCHAR(255) NOT NULL	—
created_at	DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP	—
orders
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
customer_id	INT NOT NULL	FK → customers.id
order_date	DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP	—
status	ENUM('Pending','Paid','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending'	—
total_amount	DECIMAL(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)	—
shipping_address	VARCHAR(255) NOT NULL	—
order_items
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
order_id	INT NOT NULL	FK → orders.id
book_id	INT NOT NULL	FK → books.id
quantity	INT NOT NULL CHECK (quantity > 0)	—
unit_price	DECIMAL(10,2) NOT NULL CHECK (unit_price > 0)	—
subtotal	DECIMAL(14,2) GENERATED ALWAYS AS (quantity * unit_price) VIRTUAL	—
Unique pair: order_id, book_id.
reviews
Attribute	Data type / constraints	Key
id	INT AUTO_INCREMENT	PK
customer_id	INT NOT NULL	FK → customers.id
book_id	INT NOT NULL	FK → books.id
rating	INT NOT NULL CHECK (rating BETWEEN 1 AND 5)	—
comment	TEXT	—
review_date	DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP	—
Unique pair: customer_id, book_id.
Normalization
- 1NF: atomic fields; separate rows for each author/category association.
- 2NF: composite junction keys have no partial dependencies; order line facts depend on the order/book pair.
- 3NF: publisher and customer facts are separate; historical sale prices and shipping addresses describe the transaction. Subtotal is virtual; stored order total is a controlled derived aggregate maintained by triggers, an explicit exception to a redundancy-free logical design.
Business rules
One review per customer/book pair; one line per order/book pair. Category hierarchy must remain acyclic (application rule). Prices use USD.
