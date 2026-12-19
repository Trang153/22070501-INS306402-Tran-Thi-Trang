/*
 * Student Name: Tran Thi Trang
 * Student ID: 22070501
 * Assignment: INS306402 - Homework 05
 * Database: university_db (created in Homework 04)
 */

USE university_db;

/*
 * Query 1: All Students
 * Description: Retrieves every column for all students in the university.
 * Expected Output: 5 student records with all columns from the students table.
 */
SELECT *
FROM students
ORDER BY id;

/*
 * Expected Output:
 * +----+--------------+----------------+------------------------+--------+------------+------+---------------+---------------------+
 * | id | student_code | full_name      | email                  | gender | dob        | gpa  | department_id | created_at          |
 * +----+--------------+----------------+------------------------+--------+------------+------+---------------+---------------------+
 * |  1 | 22070499     | Nguyen Bao An  | 22070499@vnu.edu.vn    | Male   | 2004-03-30 | 3.20 |             1 | [auto-generated]    |
 * |  2 | 22207103     | Pham Nhat Anh  | 22207103@vnu.edu.vn    | Female | 2004-01-11 | 3.80 |             2 | [auto-generated]    |
 * |  3 | 23073281     | Tran Minh Duc  | 23073281@vnu.edu.vn    | Male   | 2005-06-16 | 2.90 |             1 | [auto-generated]    |
 * |  4 | 23079313     | Hoang Thao May | 23079313@vnu.edu.vn    | Female | 2005-04-30 | 3.50 |             1 | [auto-generated]    |
 * |  5 | 23071910     | Le Duc Manh    | 23071910@vnu.edu.vn    | Male   | 2005-05-19 | 3.10 |             2 | [auto-generated]    |
 * +----+--------------+----------------+------------------------+--------+------------+------+---------------+---------------------+
 * (5 rows; created_at values depend on the import time)
 */

/*
 * Query 2: Students with GPA Above 3.00
 * Description: Selects students whose GPA is greater than 3.00.
 * Expected Output: 4 students with their student codes, names, and GPA.
 */
SELECT
    student_code,
    full_name,
    gpa
FROM students
WHERE gpa > 3.00
ORDER BY gpa DESC;

/*
 * Expected Output:
 * +--------------+---------------+------+
 * | student_code | full_name     | gpa  |
 * +--------------+---------------+------+
 * | 22207103     | Pham Nhat Anh | 3.80 |
 * | 23079313     | Hoang Thao May| 3.50 |
 * | 22070499     | Nguyen Bao An | 3.20 |
 * | 23071910     | Le Duc Manh   | 3.10 |
 * +--------------+---------------+------+
 * (4 rows)
 */

/*
 * Query 3: Courses in ECO Department or with at Least 3 Credits
 * Description: Selects courses that belong to the ECO department OR have at least 3 credits.
 *              This demonstrates the OR logical operator.
 * Expected Output: 5 courses with their codes, titles, credits, and department codes.
 */
SELECT
    c.course_code,
    c.title,
    c.credits,
    d.department_code
FROM courses AS c
JOIN departments AS d ON c.department_id = d.id
WHERE d.department_code = 'ECO'
   OR c.credits >= 3
ORDER BY c.course_code;

/*
 * Expected Output:
 * +-------------+---------------------+---------+-----------------+
 * | course_code | title               | credits | department_code |
 * +-------------+---------------------+---------+-----------------+
 * | INS1073     | Tin học cơ sở       |       3 | IS              |
 * | INS2080     | Cơ sở dữ liệu       |       4 | ECO             |
 * | INS2098     | Nguyên lý kế toán   |       3 | ECO             |
 * | INS3080     | Trí tuệ nhân tạo    |       3 | LANG            |
 * | INS3281     | Dự án I              |       3 | BASIC           |
 * +-------------+---------------------+---------+-----------------+
 * (5 rows)
 */

/*
 * Query 4: Students Ordered by Full Name
 * Description: Lists all students and sorts them alphabetically by full_name in ascending order.
 * Expected Output: All 5 students ordered from Hoang Thao May to Tran Minh Duc.
 */
SELECT
    student_code,
    full_name,
    gpa
FROM students
ORDER BY full_name ASC;

/*
 * Expected Output:
 * +--------------+----------------+------+
 * | student_code | full_name      | gpa  |
 * +--------------+----------------+------+
 * | 23079313     | Hoang Thao May | 3.50 |
 * | 23071910     | Le Duc Manh    | 3.10 |
 * | 22070499     | Nguyen Bao An  | 3.20 |
 * | 22207103     | Pham Nhat Anh  | 3.80 |
 * | 23073281     | Tran Minh Duc  | 2.90 |
 * +--------------+----------------+------+
 * (5 rows)
 */

/*
 * Query 5: Top 3 Highest Enrollment Grades
 * Description: Shows the three highest grades recorded in enrollments.
 *              The query joins enrollments with students and courses for readable results.
 * Expected Output: 3 enrollment records ordered by grade from highest to lowest.
 */
SELECT
    s.student_code,
    s.full_name AS student_name,
    c.course_code,
    e.grade
FROM enrollments AS e
JOIN students AS s ON e.student_id = s.id
JOIN courses AS c ON e.course_id = c.id
ORDER BY e.grade DESC
LIMIT 3;

/*
 * Expected Output:
 * +--------------+----------------+-------------+------+
 * | student_code | student_name   | course_code | grade|
 * +--------------+----------------+-------------+------+
 * | 23071910     | Le Duc Manh    | INS3080     | 3.90 |
 * | 22070499     | Nguyen Bao An  | INS3009     | 3.80 |
 * | 23079313     | Hoang Thao May | INS1073     | 3.70 |
 * +--------------+----------------+-------------+------+
 * (3 rows)
 */

/*
 * Query 6: Courses with "Co so" in the Title
 * Description: Finds course titles containing the phrase "Cơ sở" using the LIKE operator.
 *              The database collation is case-insensitive.
 * Expected Output: 2 matching courses.
 */
SELECT
    course_code,
    title,
    credits
FROM courses
WHERE title LIKE '%Cơ sở%'
ORDER BY course_code;

/*
 * Expected Output:
 * +-------------+----------------+---------+
 * | course_code | title          | credits |
 * +-------------+----------------+---------+
 * | INS1073     | Tin học cơ sở  |       3 |
 * | INS2080     | Cơ sở dữ liệu  |       4 |
 * +-------------+----------------+---------+
 * (2 rows)
 */

/*
 * Query 7: Number of Students per Department
 * Description: Counts the students in each department.
 *              The INNER JOIN includes only departments that currently have students.
 * Expected Output: 2 departments, with 3 students in IS and 2 students in ECO.
 */
SELECT
    d.department_code,
    d.department_name,
    COUNT(s.id) AS student_count
FROM departments AS d
JOIN students AS s ON d.id = s.department_id
GROUP BY d.id, d.department_code, d.department_name
ORDER BY d.department_code;

/*
 * Expected Output:
 * +-----------------+------------------------------+---------------+
 * | department_code | department_name              | student_count |
 * +-----------------+------------------------------+---------------+
 * | ECO             | Khoa Kinh tế và Quản lý      |             2 |
 * | IS              | Khoa Các khoa học ứng dụng   |             3 |
 * +-----------------+------------------------------+---------------+
 * (2 rows)
 */

/*
 * Query 8: Students Enrolled in More Than 2 Courses
 * Description: Groups enrollments by student and uses HAVING to keep only students
 *              whose number of enrolled courses is greater than 2.
 * Expected Output: 1 student with 3 course enrollments.
 */
SELECT
    s.student_code,
    s.full_name,
    COUNT(e.id) AS course_count
FROM students AS s
JOIN enrollments AS e ON s.id = e.student_id
GROUP BY s.id, s.student_code, s.full_name
HAVING COUNT(e.id) > 2
ORDER BY course_count DESC;

/*
 * Expected Output:
 * +--------------+---------------+--------------+
 * | student_code | full_name     | course_count |
 * +--------------+---------------+--------------+
 * | 22207103     | Pham Nhat Anh |            3 |
 * +--------------+---------------+--------------+
 * (1 row)
 */

/*
 * Query 9: Courses with Instructor Names
 * Description: Joins courses and instructors through instructor_id to show each course
 *              with the name of its assigned instructor.
 * Expected Output: 6 courses with their course codes, titles, and instructor names.
 */
SELECT
    c.course_code,
    c.title AS course_title,
    i.full_name AS instructor_name
FROM courses AS c
LEFT JOIN instructors AS i ON c.instructor_id = i.id
ORDER BY c.course_code;

/*
 * Expected Output:
 * +-------------+---------------------+-------------------+
 * | course_code | course_title        | instructor_name   |
 * +-------------+---------------------+-------------------+
 * | INS1073     | Tin học cơ sở       | Nguyen Quang Thuan|
 * | INS2080     | Cơ sở dữ liệu       | Nguyen Thu Ha     |
 * | INS2098     | Nguyên lý kế toán   | Nguyen Thu Ha     |
 * | INS3009     | Khởi nghiệp         | Truong Cong Doan  |
 * | INS3080     | Trí tuệ nhân tạo    | Hoang Trong Tien  |
 * | INS3281     | Dự án I              | Tran Anh Nguyet   |
 * +-------------+---------------------+-------------------+
 * (6 rows)
 */

/*
 * Query 10: Enrollment Details with Student, Course, and Semester
 * Description: Joins four tables to display each enrollment with the student name,
 *              course title, semester name, numeric grade, and letter grade.
 * Expected Output: 10 enrollment records with student, course, semester, and grade details.
 */
SELECT
    e.id AS enrollment_id,
    s.full_name AS student_name,
    c.title AS course_title,
    sem.semester_name,
    e.grade,
    e.grade_letter
FROM enrollments AS e
JOIN students AS s ON e.student_id = s.id
JOIN courses AS c ON e.course_id = c.id
JOIN semesters AS sem ON e.semester_id = sem.id
ORDER BY e.id;

/*
 * Expected Output:
 * +---------------+----------------+---------------------+----------------+-------+-------------+
 * | enrollment_id | student_name   | course_title        | semester_name  | grade | grade_letter|
 * +---------------+----------------+---------------------+----------------+-------+-------------+
 * |             1 | Pham Nhat Anh  | Cơ sở dữ liệu       | Mùa Hè 2026    |  3.60 | A           |
 * |             2 | Tran Minh Duc  | Tin học cơ sở       | Mùa Hè 2026    |  3.20 | B           |
 * |             3 | Hoang Thao May | Khởi nghiệp         | Mùa Hè 2026    |  2.80 | B           |
 * |             4 | Le Duc Manh    | Trí tuệ nhân tạo    | Mùa Xuân 2026  |  3.90 | A           |
 * |             5 | Pham Nhat Anh  | Dự án I              | Mùa Xuân 2026  |  3.40 | B           |
 * |             6 | Tran Minh Duc  | Nguyên lý kế toán   | Mùa Thu 2025   |  2.50 | C           |
 * |             7 | Hoang Thao May | Tin học cơ sở       | Mùa Thu 2025   |  3.70 | A           |
 * |             8 | Le Duc Manh    | Cơ sở dữ liệu       | Mùa Xuân 2026  |  3.00 | B           |
 * |             9 | Nguyen Bao An  | Khởi nghiệp         | Mùa Thu 2025   |  3.80 | A           |
 * |            10 | Pham Nhat Anh  | Nguyên lý kế toán   | Mùa Hè 2026    |  2.20 | C           |
 * +---------------+----------------+---------------------+----------------+-------+-------------+
 * (10 rows)
 */
