-- ============================================================
-- Campus Academy — practice questions
-- Load create.sql, then insert.sql, then answer these in SQL.
-- Write your query under each question. Start simple, then
-- add filtering, ordering, calculating, grouping, and joining.
-- ============================================================


-- ------------------------------------------------------------
-- PART 1 — Simple SELECT
-- Read rows from one table. Choose columns. Limit the result.
-- ------------------------------------------------------------

-- 1. Show every column of every student.
    SELECT * FROM STUDENTS;
-- 2. Show the name and building of every department.
    SELECT name, building FROM departments;
-- 3. Show the first 5 students (any 5 rows is fine for now).
    SELECT first_name, last_name FROM students LIMIT 5;

-- ------------------------------------------------------------
-- PART 2 — Filtering with WHERE
-- Keep only the rows that match a condition.
-- ------------------------------------------------------------

-- 4. List students who live in Madrid.
    SELECT * FROM students WHERE city = 'Madrid';
-- 5. List enrollments with a grade of 8 or higher.
    SELECT * FROM enrollments WHERE grade >= 8;

-- 6. List students enrolled in 2024 who live in Barcelona.
    SELECT * FROM students WHERE enrollment_year = 2024 AND city = 'Barcelona';


-- ------------------------------------------------------------
-- PART 3 — Ordering with ORDER BY
-- Sort the result. ASC is ascending, DESC is descending.
-- ------------------------------------------------------------


-- 7. List courses ordered by credits, from highest to lowest.
    SELECT * FROM courses ORDER BY credits DESC;
-- 8. List students ordered by city, then by last name.
    SELECT * FROM students ORDER BY city, last_name;
-- ------------------------------------------------------------
-- PART 4 — Calculating
-- Build new values from existing columns.
-- ------------------------------------------------------------

-- 9. Show each teacher's first name, last name, and salary
--     after a 10% raise. Name the new column raised_salary.
    SELECT first_name,last_name,salary,sum(salary + (salary * 0.1)) AS raised_salary FROM teachers group GROUP BY first_
name, last_name,salary;

-- 10. Show each course title and its credits multiplied by 10
--     as credit_points.
    SELECT title,sum(credits * 10) AS credit_points FROM courses GROUP BY title;

-- 11. Show each graded enrollment and the grade as a percentage
--     out of 100. Name the column grade_percent.
--     Example: grade 8.50 becomes 85.00
    SELECT enrollment_id,grade, ROUND(SUM(grade * 10),2) FROM enrollments GROUP BY enrollment_id;


-- ------------------------------------------------------------
-- PART 5 — Grouping and aggregate functions
-- COUNT, SUM, AVG, MIN, MAX. Use GROUP BY. Filter groups with HAVING.
-- ------------------------------------------------------------


-- 12. How many students live in each city?
    SELECT city,COUNT(*) FROM students GROUP BY city;

-- 13. What is the average salary of all teachers?
    SELECT ROUND(AVG(salary),2) FROM teachers;

-- 14. What is the average salary in each department_id?
    SELECT department_id, ROUND(AVG(salary),2) FROM teachers GROUP BY department_id;

-- 15. How many courses does each teacher_id teach?
    SELECT course_id, count(teacher_id) FROM courses GROUP BY course_id;

-- 16. What is the highest, lowest, and average grade
--     in enrollments? Ignore rows where grade is NULL.
    SELECT enrollment_id,ROUND(AVG(grade),2),MIN(grade),MAX(grade) FROM enrollments group by enrollment_id HAVING grade IS
NOT NULL;
-- 17. How many enrollments does each course_id have?
    SELECT course_id, COUNT(student_id) FROM enrollments GROUP BY course_id;

-- 18. Which cities have more than 3 students?
--     Hint: GROUP BY,  HAVING

    SELECT city,COUNT(students) FROM students GROUP BY city HAVING COUNT(students) > 3;

-- ------------------------------------------------------------
-- PART 6 — Joining tables
-- Combine rows from two or more tables using matching keys.
-- Look at erd.png if you are unsure which columns to match.
-- ------------------------------------------------------------

-- 19. List each teacher with the name of their department.
--     Show first_name, last_name, and the department name.
    SELECT t.first_name, t.last_name, d.name FROM teachers AS t INNER JOIN departments AS d ON d.department_id  = t.department_id;

-- 20. List each course with the last name of the teacher who teaches it.
    SELECT t.last_name, c.title FROM courses AS c INNER JOIN teachers AS t ON t.teacher_id = c.teacher_id;
 

-- 21. List each enrollment with the student's last name and the course title.
    SELECT s.last_name, c.title FROM enrollments AS e INNER JOIN students AS s ON s.student_id = e.student_id INNER JOIN courses AS c ON c.course_id = e.course_id;



-- 22. List each course title, the teacher's last name, and the department name.
    SELECT c.title, t.last_name, d.name FROM teachers AS t INNER JOIN 
-- 23. List each student and how many courses they are enrolled in. Include students with zero enrollments.

-- 24. Which students have no enrollments?

-- 25. For each city, show the average grade of students from that city.
