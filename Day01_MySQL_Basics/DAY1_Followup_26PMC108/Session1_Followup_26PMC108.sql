

USE college_db;


INSERT INTO department (department_name, building)
VALUES
    ('Science', 'Block C'),
    ('Arts', 'Block D');


INSERT INTO student
    (student_name, email, age, admission_date, department_id)
VALUES
    ('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15',1),
    ('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01',2),
    ('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10',1),
    ('Amit Singh', 'amit@gmail.com', 18, '2026-06-20',2);



INSERT INTO course
    (course_name, course_code, credits, department_id)
VALUES
    ('BSc Computer Science', 'CS101', 3,1),
    ('BCom', 'CM101', 3,2),
    ('BA English', 'EN101', 3,5);
     
     

-- Check inserted data.
SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;

-- =========================================================
-- PART B: MODIFYING DATA (UPDATE & DELETE)
-- =========================================================

-- B1. Move Alan to Commerce.
UPDATE student
SET department_id = (
    SELECT department_id
    FROM department
    WHERE department_name = 'Commerce'
)
WHERE student_id = 1;

-

-- B3. Delete Amit Singh.
DELETE FROM student
WHERE student_id = 10;


-- PART C: ALTERING TABLE STRUCTURE
-- =========================================================

-- C5. Add phone_number to student.
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- C6. Increase student_name from VARCHAR(60) to VARCHAR(100).
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;

-- C7. Remove building from department.
ALTER TABLE department
DROP COLUMN building;

-- Verify changed structures.
DESCRIBE student;
DESCRIBE department;

-- =========================================================
-- PART D: QUERYING DATA
-- =========================================================

-- D8. Students older than 20 AND in department_id 1.
-- The exercise specifically asks for department_id = 1.
SELECT *
FROM student
WHERE age > 20
  AND department_id = 1;

-- D9. Students whose email ends with @gmail.com.
SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

-- D10. Students ordered by admission date, newest first.
SELECT *
FROM student
ORDER BY admission_date DESC;

-- D11(a). Total number of students.
SELECT COUNT(*) AS total_students
FROM student;

-- D11(b). Average age of students.
SELECT AVG(age) AS average_age
FROM student;

-- D12. Number of students in each department.
SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;

-- D13. Student name, email and department name.
SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
    ON student.department_id = department.department_id;

-- End of Follow-up Exercise.

