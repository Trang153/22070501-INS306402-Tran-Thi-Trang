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
