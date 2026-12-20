-- ================================================
-- Practice 06 - Exercise 1
-- Blog Database Design
-- ================================================

/*
Database relationships:
- Users and Posts: 1:N
- Users and Comments: 1:N
- Categories and Posts: 1:N
- Posts and Comments: 1:N
- Posts and Tags: M:N through post_tags

Normalization:
Each table stores information about one entity.
The post_tags junction table resolves the
many-to-many relationship without repeating data.
*/

CREATE DATABASE IF NOT EXISTS blog_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE blog_db;

-- 1. Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    created_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Create categories table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB;

-- 3. Create posts table
CREATE TABLE IF NOT EXISTS posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_post_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_post_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 4. Create comments table
CREATE TABLE IF NOT EXISTS comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_comment_post
        FOREIGN KEY (post_id)
        REFERENCES posts(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_comment_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Create tags table
CREATE TABLE IF NOT EXISTS tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 6. Create post_tags junction table
CREATE TABLE IF NOT EXISTS post_tags (
    post_id INT NOT NULL,
    tag_id INT NOT NULL,

    PRIMARY KEY (post_id, tag_id),

    CONSTRAINT fk_posttag_post
        FOREIGN KEY (post_id)
        REFERENCES posts(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_posttag_tag
        FOREIGN KEY (tag_id)
        REFERENCES tags(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- ================================================
-- INSERT SAMPLE DATA
-- ================================================

-- Insert fictional users
INSERT INTO users
    (id, username, full_name, email)
VALUES
    (1, 'author01', 'Demo Author A',
     'author1@example.com'),

    (2, 'author02', 'Demo Author B',
     'author2@example.com'),

    (3, 'reader01', 'Demo Reader A',
     'reader1@example.com'),

    (4, 'reader02', 'Demo Reader B',
     'reader2@example.com');

-- Insert categories
INSERT INTO categories (id, name, description)
VALUES
    (1, 'Technology', 'Technology articles'),
    (2, 'Education', 'Learning and education'),
    (3, 'Lifestyle', 'Daily life and personal growth');

-- Insert posts
INSERT INTO posts
    (id, user_id, category_id, title, content)
VALUES
    (1, 1, 1, 'Introduction to PHP',
     'Learn the basic concepts of PHP programming.'),

    (2, 1, 1, 'Getting Started with MySQL',
     'An introduction to relational databases.'),

    (3, 2, 2, 'Effective Study Methods',
     'Useful techniques for improving study habits.'),

    (4, 2, 3, 'Building Healthy Habits',
     'Simple habits for a healthier lifestyle.'),

    (5, 1, 1, 'Database Normalization',
     'Understanding first, second and third normal forms.');

-- Insert comments
INSERT INTO comments (post_id, user_id, content)
VALUES
    (1, 3, 'This article is very helpful.'),
    (1, 4, 'Thank you for sharing.'),
    (2, 3, 'A great introduction to MySQL.'),
    (3, 4, 'I will try these study methods.'),
    (4, 3, 'Very useful advice.'),
    (5, 2, 'A clear explanation of normalization.');

-- Insert tags
INSERT INTO tags (id, name)
VALUES
    (1, 'PHP'),
    (2, 'MySQL'),
    (3, 'Programming'),
    (4, 'Database'),
    (5, 'Learning'),
    (6, 'Lifestyle');

-- Assign tags to posts
INSERT INTO post_tags (post_id, tag_id)
VALUES
    (1, 1),
    (1, 3),
    (1, 5),
    (2, 2),
    (2, 4),
    (3, 5),
    (4, 6),
    (5, 2),
    (5, 4),
    (5, 5);


-- ================================================
-- VERIFICATION QUERIES
-- ================================================

-- Query 1: Display posts with authors and categories
SELECT
    p.id AS post_id,
    p.title AS post_title,
    u.full_name AS author_name,
    c.name AS category_name
FROM posts AS p
JOIN users AS u
    ON p.user_id = u.id
JOIN categories AS c
    ON p.category_id = c.id
ORDER BY p.id;

-- Query 2: Display posts with their tags
SELECT
    p.title AS post_title,
    GROUP_CONCAT(
        t.name ORDER BY t.name SEPARATOR ', '
    ) AS tags
FROM posts AS p
LEFT JOIN post_tags AS pt
    ON p.id = pt.post_id
LEFT JOIN tags AS t
    ON pt.tag_id = t.id
GROUP BY p.id, p.title
ORDER BY p.id;

-- Query 3: Count comments for each post
SELECT
    p.title AS post_title,
    COUNT(c.id) AS total_comments
FROM posts AS p
LEFT JOIN comments AS c
    ON p.id = c.post_id
GROUP BY p.id, p.title
ORDER BY total_comments DESC, p.id;
