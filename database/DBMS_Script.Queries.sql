USE student_management;

SHOW TABLES;

SELECT * FROM students;
SELECT * FROM teachers;
SELECT * FROM departments;
SELECT * FROM courses;
SELECT * FROM enrollments;


USE student_management;

SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.grade
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id;
    
    USE student_management;

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students,
    AVG(e.grade) AS average_grade,
    MAX(e.grade) AS highest_grade,
    MIN(e.grade) AS lowest_grade
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;


USE student_management;

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students,
    ROUND(AVG(e.grade), 2) AS average_grade
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.grade) > 85
ORDER BY average_grade DESC;

USE student_management;

CREATE OR REPLACE VIEW student_course_view AS
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.grade,
    e.enrollment_date
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id;
    
    SELECT * FROM student_course_view;
