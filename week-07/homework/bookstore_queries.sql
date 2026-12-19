-- Student Name: Tran Thi Trang
-- Student ID: 22070501
-- Assignment: INS306402 - Homework 07
-- Date: 2026-12-19
-- Database: Online Bookstore (Homework 06)
-- Sales/spending/revenue include Paid, Shipped and Delivered orders only.
-- Order counts include all placed orders, including Pending and Cancelled.
-- Monetary values are USD. Expected results use the original HW06 seed.

USE bookstore_db;

-- Query 1: Books with Authors
-- Lists every book and its authors, one row per author.
SELECT b.title AS book_title, b.isbn, a.full_name AS author_name
FROM books AS b
LEFT JOIN book_authors AS ba ON b.id = ba.book_id
LEFT JOIN authors AS a ON ba.author_id = a.id
ORDER BY b.id, a.id;

/* Expected Output:
+------------------------+---------------+--------------+
| book_title             | isbn          | author_name  |
+------------------------+---------------+--------------+
| The Quiet Garden       | 9780000000019 | Alice Morgan |
| Learning SQL           | 9780000000026 | Daniel Park  |
| Learning SQL           | 9780000000026 | Maya Chen    |
| Practical Data Science | 9780000000033 | Maya Chen    |
| Letters from Yesterday | 9780000000040 | Oliver Reed  |
| Small Steps Forward    | 9780000000057 | Lina Nguyen  |
| Beyond the Stars       | 9780000000064 | Sofia Rivera |
| Web Development Basics | 9780000000071 | Daniel Park  |
| Web Development Basics | 9780000000071 | Lina Nguyen  |
| The Last Orbit         | 9780000000088 | Alice Morgan |
| The Last Orbit         | 9780000000088 | Sofia Rivera |
+------------------------+---------------+--------------+
(11 rows)
*/

-- Query 2: Order Details
-- Lists order lines with customer, date, book, quantity and historical line total.
SELECT o.id AS order_id, c.full_name AS customer_name, o.order_date,
       b.title AS book_title, oi.quantity,
       oi.quantity * oi.unit_price AS line_total
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN books AS b ON oi.book_id = b.id
ORDER BY o.order_date DESC, o.id, oi.id;

/* Expected Output:
+----------+-----------------+---------------------+------------------------+----------+------------+
| order_id | customer_name   | order_date          | book_title             | quantity | line_total |
+----------+-----------------+---------------------+------------------------+----------+------------+
| 6        | Demo Customer A | 2026-11-01 08:45:00 | Beyond the Stars       | 1        | 20.00      |
| 6        | Demo Customer A | 2026-11-01 08:45:00 | Web Development Basics | 1        | 22.00      |
| 5        | Demo Customer E | 2026-10-20 11:00:00 | Practical Data Science | 1        | 32.00      |
| 5        | Demo Customer E | 2026-10-20 11:00:00 | Small Steps Forward    | 2        | 36.00      |
| 4        | Demo Customer D | 2026-10-15 15:20:00 | The Quiet Garden       | 1        | 12.50      |
| 4        | Demo Customer D | 2026-10-15 15:20:00 | Web Development Basics | 2        | 44.00      |
| 3        | Demo Customer C | 2026-10-10 14:00:00 | Letters from Yesterday | 1        | 15.00      |
| 3        | Demo Customer C | 2026-10-10 14:00:00 | Beyond the Stars       | 2        | 40.00      |
| 3        | Demo Customer C | 2026-10-10 14:00:00 | The Last Orbit         | 1        | 16.50      |
| 2        | Demo Customer B | 2026-10-05 10:30:00 | Learning SQL           | 1        | 25.00      |
| 2        | Demo Customer B | 2026-10-05 10:30:00 | Practical Data Science | 1        | 32.00      |
| 2        | Demo Customer B | 2026-10-05 10:30:00 | Web Development Basics | 1        | 22.00      |
| 1        | Demo Customer A | 2026-10-01 09:00:00 | The Quiet Garden       | 2        | 25.00      |
| 1        | Demo Customer A | 2026-10-01 09:00:00 | Learning SQL           | 1        | 25.00      |
| 1        | Demo Customer A | 2026-10-01 09:00:00 | Small Steps Forward    | 1        | 18.00      |
+----------+-----------------+---------------------+------------------------+----------+------------+
(15 rows)
*/

-- Query 3: Books with Publisher and Categories
-- Lists each book with its publisher and all categories (one row per category).
SELECT b.title AS book_title, p.name AS publisher_name,
       c.name AS category_name
FROM books AS b
JOIN publishers AS p ON b.publisher_id = p.id
LEFT JOIN book_categories AS bc ON b.id = bc.book_id
LEFT JOIN categories AS c ON bc.category_id = c.id
ORDER BY b.id, c.id;

/* Expected Output:
+------------------------+------------------+------------------+
| book_title             | publisher_name   | category_name    |
+------------------------+------------------+------------------+
| The Quiet Garden       | Blue Oak Books   | Fiction          |
| Learning SQL           | Maple Press      | Technology       |
| Learning SQL           | Maple Press      | Data Science     |
| Practical Data Science | Maple Press      | Technology       |
| Practical Data Science | Maple Press      | Data Science     |
| Letters from Yesterday | Blue Oak Books   | Fiction          |
| Small Steps Forward    | Lotus Publishing | Self Development |
| Beyond the Stars       | Horizon House    | Fiction          |
| Beyond the Stars       | Horizon House    | Science Fiction  |
| Web Development Basics | Lotus Publishing | Technology       |
| The Last Orbit         | Horizon House    | Fiction          |
| The Last Orbit         | Horizon House    | Science Fiction  |
+------------------------+------------------+------------------+
(12 rows)
*/

-- Query 4: Sales by Book
-- Totals quantities and revenue for paid, shipped or delivered orders, including books without sales.
SELECT b.title AS book_title,
       COALESCE(SUM(s.quantity), 0) AS total_quantity_sold,
       COALESCE(SUM(s.line_total), 0.00) AS total_revenue
FROM books AS b
LEFT JOIN (
    SELECT oi.book_id, oi.quantity, oi.quantity * oi.unit_price AS line_total
    FROM order_items AS oi
    JOIN orders AS o ON oi.order_id = o.id
    WHERE o.status IN ('Paid', 'Shipped', 'Delivered')
) AS s ON b.id = s.book_id
GROUP BY b.id, b.title
ORDER BY total_revenue DESC, b.id;

/* Expected Output:
+------------------------+---------------------+---------------+
| book_title             | total_quantity_sold | total_revenue |
+------------------------+---------------------+---------------+
| Web Development Basics | 3                   | 66.00         |
| Practical Data Science | 2                   | 64.00         |
| Small Steps Forward    | 3                   | 54.00         |
| Learning SQL           | 2                   | 50.00         |
| Beyond the Stars       | 2                   | 40.00         |
| The Quiet Garden       | 3                   | 37.50         |
| The Last Orbit         | 1                   | 16.50         |
| Letters from Yesterday | 1                   | 15.00         |
+------------------------+---------------------+---------------+
(8 rows)
*/

-- Query 5: Customer Order Summary
-- Counts all placed orders and sums paid, shipped or delivered order totals; includes customers without orders.
SELECT c.full_name AS customer_name, COUNT(o.id) AS order_count,
       COALESCE(SUM(CASE WHEN o.status IN ('Paid', 'Shipped', 'Delivered')
                         THEN o.total_amount ELSE 0 END), 0.00) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id
GROUP BY c.id, c.full_name
ORDER BY c.id;

/* Expected Output:
+-----------------+-------------+-------------+
| customer_name   | order_count | total_spent |
+-----------------+-------------+-------------+
| Demo Customer A | 2           | 68.00       |
| Demo Customer B | 1           | 79.00       |
| Demo Customer C | 1           | 71.50       |
| Demo Customer D | 1           | 56.50       |
| Demo Customer E | 1           | 68.00       |
+-----------------+-------------+-------------+
(5 rows)
*/

-- Query 6: Books Above Average Price
-- Finds books priced above the average catalog price using a scalar subquery.
SELECT title AS book_title, price
FROM books
WHERE price > (SELECT AVG(price) FROM books)
ORDER BY price DESC, id;

/* Expected Output:
+------------------------+-------+
| book_title             | price |
+------------------------+-------+
| Practical Data Science | 32.00 |
| Learning SQL           | 25.00 |
| Web Development Basics | 22.00 |
+------------------------+-------+
(3 rows)
*/

-- Query 7: Best-Selling Author
-- Returns every author tied for the highest sold quantity; coauthors each receive full credit.
WITH author_sales AS (
    SELECT a.id AS author_id, a.full_name AS author_name,
           COALESCE(SUM(CASE WHEN o.status IN ('Paid', 'Shipped', 'Delivered')
                             THEN oi.quantity ELSE 0 END), 0) AS total_quantity_sold
    FROM authors AS a
    LEFT JOIN book_authors AS ba ON a.id = ba.author_id
    LEFT JOIN order_items AS oi ON ba.book_id = oi.book_id
    LEFT JOIN orders AS o ON oi.order_id = o.id
    GROUP BY a.id, a.full_name
)
SELECT author_name, total_quantity_sold
FROM author_sales
WHERE total_quantity_sold = (SELECT MAX(total_quantity_sold) FROM author_sales)
ORDER BY author_id;

/* Expected Output:
+-------------+---------------------+
| author_name | total_quantity_sold |
+-------------+---------------------+
| Lina Nguyen | 6                   |
+-------------+---------------------+
(1 rows)
*/

-- Query 8: Prolific Reviewers
-- Finds customers with more than two reviews rated at least three stars.
SELECT c.full_name AS customer_name, COUNT(r.id) AS review_count
FROM customers AS c
JOIN reviews AS r ON c.id = r.customer_id
WHERE r.rating >= 3
GROUP BY c.id, c.full_name
HAVING COUNT(r.id) > 2
ORDER BY review_count DESC, c.id;

/* Expected Output:
+-----------------+--------------+
| customer_name   | review_count |
+-----------------+--------------+
| Demo Customer A | 3            |
| Demo Customer B | 3            |
| Demo Customer C | 3            |
+-----------------+--------------+
(3 rows)
*/

-- Query 9: Book Sales Summary View
-- Creates a reusable view with independent sales and review aggregates to prevent double counting.
CREATE OR REPLACE VIEW v_book_sales_summary AS
SELECT b.title AS book_title, b.isbn, p.name AS publisher_name,
       COALESCE(s.total_quantity_sold, 0) AS total_quantity_sold,
       COALESCE(s.total_revenue, 0.00) AS total_revenue,
       r.average_rating, COALESCE(r.review_count, 0) AS review_count
FROM books AS b
JOIN publishers AS p ON b.publisher_id = p.id
LEFT JOIN (
    SELECT oi.book_id, SUM(oi.quantity) AS total_quantity_sold,
           SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM order_items AS oi
    JOIN orders AS o ON oi.order_id = o.id
    WHERE o.status IN ('Paid', 'Shipped', 'Delivered')
    GROUP BY oi.book_id
) AS s ON b.id = s.book_id
LEFT JOIN (
    SELECT book_id, ROUND(AVG(rating), 2) AS average_rating,
           COUNT(id) AS review_count
    FROM reviews
    GROUP BY book_id
) AS r ON b.id = r.book_id;

SELECT book_title, isbn, publisher_name, total_quantity_sold,
       total_revenue, average_rating, review_count
FROM v_book_sales_summary
ORDER BY isbn;

/* Expected Output:
+------------------------+---------------+------------------+---------------------+---------------+----------------+--------------+
| book_title             | isbn          | publisher_name   | total_quantity_sold | total_revenue | average_rating | review_count |
+------------------------+---------------+------------------+---------------------+---------------+----------------+--------------+
| The Quiet Garden       | 9780000000019 | Blue Oak Books   | 3                   | 37.50         | 4.50           | 2            |
| Learning SQL           | 9780000000026 | Maple Press      | 2                   | 50.00         | 4.50           | 2            |
| Practical Data Science | 9780000000033 | Maple Press      | 2                   | 64.00         | 5.00           | 1            |
| Letters from Yesterday | 9780000000040 | Blue Oak Books   | 1                   | 15.00         | 4.00           | 1            |
| Small Steps Forward    | 9780000000057 | Lotus Publishing | 3                   | 54.00         | 4.00           | 1            |
| Beyond the Stars       | 9780000000064 | Horizon House    | 2                   | 40.00         | 5.00           | 1            |
| Web Development Basics | 9780000000071 | Lotus Publishing | 3                   | 66.00         | 4.00           | 1            |
| The Last Orbit         | 9780000000088 | Horizon House    | 1                   | 16.50         | 3.00           | 1            |
+------------------------+---------------+------------------+---------------------+---------------+----------------+--------------+
(8 rows)
*/

-- Query 10: Monthly Revenue Report
-- Reports all twelve months of the current year, counting all placed orders but only recognized sales quantities and revenue.
SELECT m.month_number,
       ELT(m.month_number, 'January', 'February', 'March', 'April',
           'May', 'June', 'July', 'August', 'September', 'October',
           'November', 'December') AS month_name,
       COALESCE(s.order_count, 0) AS order_count,
       COALESCE(s.total_items_sold, 0) AS total_items_sold,
       COALESCE(s.total_revenue, 0.00) AS total_revenue
FROM (
    SELECT 1 AS month_number UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
    UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
) AS m
LEFT JOIN (
    SELECT MONTH(o.order_date) AS month_number,
           COUNT(DISTINCT o.id) AS order_count,
           SUM(CASE WHEN o.status IN ('Paid', 'Shipped', 'Delivered')
                    THEN COALESCE(oi.quantity, 0) ELSE 0 END) AS total_items_sold,
           SUM(CASE WHEN o.status IN ('Paid', 'Shipped', 'Delivered')
                    THEN COALESCE(oi.quantity * oi.unit_price, 0) ELSE 0 END) AS total_revenue
    FROM orders AS o
    LEFT JOIN order_items AS oi ON o.id = oi.order_id
    WHERE YEAR(o.order_date) = YEAR(CURRENT_DATE)
    GROUP BY MONTH(o.order_date)
) AS s ON m.month_number = s.month_number
ORDER BY m.month_number;

/* Expected Output (current year = 2026; other years depend on data):
+--------------+------------+-------------+------------------+---------------+
| month_number | month_name | order_count | total_items_sold | total_revenue |
+--------------+------------+-------------+------------------+---------------+
| 1            | January    | 0           | 0                | 0.00          |
| 2            | February   | 0           | 0                | 0.00          |
| 3            | March      | 0           | 0                | 0.00          |
| 4            | April      | 0           | 0                | 0.00          |
| 5            | May        | 0           | 0                | 0.00          |
| 6            | June       | 0           | 0                | 0.00          |
| 7            | July       | 0           | 0                | 0.00          |
| 8            | August     | 0           | 0                | 0.00          |
| 9            | September  | 0           | 0                | 0.00          |
| 10           | October    | 5           | 17               | 343.00        |
| 11           | November   | 1           | 0                | 0.00          |
| 12           | December   | 0           | 0                | 0.00          |
+--------------+------------+-------------+------------------+---------------+
(12 rows)
*/
