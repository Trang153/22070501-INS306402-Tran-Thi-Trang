-- ================================================
-- Practice 04 - Exercise 1
-- Student Management Database
-- ================================================

CREATE DATABASE IF NOT EXISTS student_management
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE student_management;

-- Create classes table
CREATE TABLE IF NOT EXISTS classes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Create students table
CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    class INT NOT NULL,
    gpa DECIMAL(3,2) NOT NULL DEFAULT 0.00,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_student_gpa
        CHECK (gpa BETWEEN 0 AND 4),

    CONSTRAINT fk_student_class
        FOREIGN KEY (class)
        REFERENCES classes(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Insert sample classes
INSERT INTO classes (id, name, department)
VALUES
    (1, 'MIS01', 'Management Information Systems'),
    (2, 'IT01', 'Information Technology'),
    (3, 'BA01', 'Business Administration');

-- Insert fictional student records
INSERT INTO students
    (student_id, name, email, phone, class, gpa)
VALUES
    ('SV001', 'Demo Student A',
     'student1@example.com', NULL, 1, 3.50),

    ('SV002', 'Demo Student B',
     'student2@example.com', NULL, 1, 3.80),

    ('SV003', 'Demo Student C',
     'student3@example.com', NULL, 2, 3.20),

    ('SV004', 'Demo Student D',
     'student4@example.com', NULL, 2, 2.90),

    ('SV005', 'Demo Student E',
     'student5@example.com', NULL, 3, 3.60);

-- Display all classes
SELECT * FROM classes;

-- Display all students
SELECT * FROM students;

-- Display students with their class information
SELECT
    s.student_id,
    s.name AS student_name,
    c.name AS class_name,
    c.department,
    s.gpa
FROM students AS s
JOIN classes AS c
    ON s.class = c.id
ORDER BY s.id;
