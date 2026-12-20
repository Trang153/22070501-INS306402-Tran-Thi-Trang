-- ================================================
-- Practice 04 - Exercise 3
-- Library Management Database
-- ================================================

/*
Database Design:

1. books:
   Stores information about library books.

2. readers:
   Stores information about registered readers.

3. borrowing_records:
   Stores book borrowing and returning transactions.

Relationships:
- Books to Borrowing Records: One-to-Many (1:N)
- Readers to Borrowing Records: One-to-Many (1:N)
- Books to Readers: Many-to-Many (M:N),
  resolved through the borrowing_records table.
*/

CREATE DATABASE IF NOT EXISTS library_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE library_db;

-- Create books table
CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publication_year SMALLINT,
    total_copies INT NOT NULL DEFAULT 1,

    CONSTRAINT chk_book_copies
        CHECK (total_copies >= 0)
) ENGINE=InnoDB;

-- Create readers table
CREATE TABLE IF NOT EXISTS readers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reader_code VARCHAR(20) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    registered_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Create borrowing records table
CREATE TABLE IF NOT EXISTS borrowing_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    reader_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,

    CONSTRAINT fk_borrowing_book
        FOREIGN KEY (book_id)
        REFERENCES books(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_borrowing_reader
        FOREIGN KEY (reader_id)
        REFERENCES readers(id)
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

-- Insert sample books
INSERT INTO books
    (id, isbn, title, author, publication_year, total_copies)
VALUES
    (1, '9780132350884', 'Clean Code',
     'Robert C. Martin', 2008, 5),

    (2, '9780201633610', 'Design Patterns',
     'Erich Gamma et al.', 1994, 3),

    (3, '9781492057611', 'Learning SQL',
     'Alan Beaulieu', 2020, 4),

    (4, '9780131103627', 'The C Programming Language',
     'Brian Kernighan and Dennis Ritchie', 1988, 2);

-- Insert fictional reader records
INSERT INTO readers
    (id, reader_code, full_name, email)
VALUES
    (1, 'RD001', 'Demo Reader A', 'reader1@example.com'),
    (2, 'RD002', 'Demo Reader B', 'reader2@example.com'),
    (3, 'RD003', 'Demo Reader C', 'reader3@example.com');

-- Insert sample borrowing records
INSERT INTO borrowing_records
    (book_id, reader_id, borrow_date, due_date, return_date)
VALUES
    (1, 1, '2026-12-01', '2026-12-15', '2026-12-10'),
    (2, 1, '2026-12-10', '2026-12-24', NULL),
    (3, 2, '2026-12-05', '2026-12-19', NULL),
    (1, 3, '2026-12-08', '2026-12-22', '2026-12-18'),
    (4, 3, '2026-12-15', '2026-12-29', NULL);

-- Display all books
SELECT * FROM books;

-- Display all readers
SELECT * FROM readers;

-- Display borrowing details and current status
SELECT
    br.id AS borrowing_id,
    r.full_name AS reader_name,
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
    END AS status

FROM borrowing_records AS br
JOIN books AS b
    ON br.book_id = b.id
JOIN readers AS r
    ON br.reader_id = r.id
ORDER BY br.id;
