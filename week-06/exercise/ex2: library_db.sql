-- ================================================
-- Practice 06 - Exercise 2
-- Library Database Design
-- ================================================

/*
Database relationships:
- Books and Borrowings: 1:N
- Members and Borrowings: 1:N
- Books and Authors: M:N through book_authors
- Books and Members: M:N through borrowings

Normalization:
Author information is stored separately from books.
The book_authors junction table prevents repeated
author information and supports multiple authors.
Borrowing records store individual transactions.
*/

CREATE DATABASE IF NOT EXISTS library_practice06
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE library_practice06;

-- 1. Create authors table
CREATE TABLE IF NOT EXISTS authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    nationality VARCHAR(100),
    biography TEXT
) ENGINE=InnoDB;

-- 2. Create books table
CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    publication_year SMALLINT,
    total_copies INT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_book_copies
        CHECK (total_copies >= 0)
) ENGINE=InnoDB;

-- 3. Create members table
CREATE TABLE IF NOT EXISTS members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_code VARCHAR(20) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    joined_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 4. Create book_authors junction table
CREATE TABLE IF NOT EXISTS book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,

    PRIMARY KEY (book_id, author_id),

    CONSTRAINT fk_bookauthor_book
        FOREIGN KEY (book_id)
        REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_bookauthor_author
        FOREIGN KEY (author_id)
        REFERENCES authors(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Create borrowings table
CREATE TABLE IF NOT EXISTS borrowings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,

    CONSTRAINT fk_borrowing_book
        FOREIGN KEY (book_id)
        REFERENCES books(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_borrowing_member
        FOREIGN KEY (member_id)
        REFERENCES members(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_due_date
        CHECK (due_date >= borrow_date),

    CONSTRAINT chk_return_date
        CHECK (
            return_date IS NULL
            OR return_date >= borrow_date
        )
) ENGINE=InnoDB;

-- ================================================
-- INSERT SAMPLE DATA
-- ================================================

-- Insert authors
INSERT INTO authors
    (id, full_name, nationality, biography)
VALUES
    (1, 'Robert C. Martin', 'American',
     'Author of software engineering books.'),

    (2, 'Alan Beaulieu', 'American',
     'Author of database and SQL books.'),

    (3, 'Brian Kernighan', 'Canadian',
     'Computer scientist and programming author.'),

    (4, 'Dennis Ritchie', 'American',
     'Computer scientist and creator of C.'),

    (5, 'Andrew Hunt', 'American',
     'Software development author.'),

    (6, 'David Thomas', 'British',
     'Software development author.');

-- Insert books
INSERT INTO books
    (id, isbn, title, publication_year, total_copies)
VALUES
    (1, '9780132350884',
     'Clean Code', 2008, 5),

    (2, '9781492057611',
     'Learning SQL', 2020, 4),

    (3, '9780131103627',
     'The C Programming Language', 1988, 3),

    (4, '9780135957059',
     'The Pragmatic Programmer', 2019, 4),

    (5, '9780134494166',
     'Clean Architecture', 2017, 3);

-- Insert fictional library members
INSERT INTO members
    (id, member_code, full_name, email)
VALUES
    (1, 'MB001', 'Demo Member A',
     'member1@example.com'),

    (2, 'MB002', 'Demo Member B',
     'member2@example.com'),

    (3, 'MB003', 'Demo Member C',
     'member3@example.com'),

    (4, 'MB004', 'Demo Member D',
     'member4@example.com');

-- Assign authors to books
INSERT INTO book_authors (book_id, author_id)
VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (3, 4),
    (4, 5),
    (4, 6),
    (5, 1);

-- Insert borrowing records
INSERT INTO borrowings
    (book_id, member_id, borrow_date,
     due_date, return_date)
VALUES
    (1, 1, '2026-12-01',
     '2026-12-15', '2026-12-10'),

    (2, 2, '2026-12-05',
     '2026-12-19', NULL),

    (3, 1, '2026-12-10',
     '2026-12-24', NULL),

    (4, 3, '2026-12-08',
     '2026-12-22', '2026-12-18'),

    (5, 4, '2026-12-12',
     '2026-12-26', NULL),

    (1, 2, '2026-12-15',
     '2026-12-29', NULL);

-- ================================================
-- VERIFICATION QUERIES
-- ================================================

-- Query 1: Display books with their authors
SELECT
    b.title AS book_title,
    b.isbn,
    GROUP_CONCAT(
        a.full_name
        ORDER BY a.full_name SEPARATOR ', '
    ) AS authors
FROM books AS b
LEFT JOIN book_authors AS ba
    ON b.id = ba.book_id
LEFT JOIN authors AS a
    ON ba.author_id = a.id
GROUP BY b.id, b.title, b.isbn
ORDER BY b.id;

-- Query 2: Display borrowing details
SELECT
    br.id AS borrowing_id,
    m.full_name AS member_name,
    b.title AS book_title,
    br.borrow_date,
    br.due_date,
    br.return_date,

    CASE
        WHEN br.return_date IS NOT NULL
            THEN 'Returned'
        WHEN br.due_date < CURDATE()
            THEN 'Overdue'
        ELSE 'Borrowed'
    END AS borrowing_status

FROM borrowings AS br
JOIN members AS m
    ON br.member_id = m.id
JOIN books AS b
    ON br.book_id = b.id
ORDER BY br.id;

-- Query 3: Calculate available book copies
SELECT
    b.title AS book_title,
    b.total_copies,
    COUNT(br.id) AS borrowed_copies,
    b.total_copies - COUNT(br.id)
        AS available_copies
FROM books AS b
LEFT JOIN borrowings AS br
    ON b.id = br.book_id
    AND br.return_date IS NULL
GROUP BY b.id, b.title, b.total_copies
ORDER BY b.id;

-- Query 4: Count books written by each author
SELECT
    a.full_name AS author_name,
    COUNT(ba.book_id) AS total_books
FROM authors AS a
LEFT JOIN book_authors AS ba
    ON a.id = ba.author_id
GROUP BY a.id, a.full_name
ORDER BY total_books DESC, a.id;
