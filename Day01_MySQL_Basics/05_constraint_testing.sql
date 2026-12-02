
/*
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Constraint Testing
Purpose  : Tests different constraints in MySQL
Author   : Alan sobin
*/

USE college_db;

-- =====================================
-- 1. Insert a department
-- =====================================

INSERT IGNORE INTO department
(department_name, building)
VALUES
('Computer Science', 'Main Block');

-- Get the department ID
SET @dept_id = (
    SELECT department_id
    FROM department
    WHERE department_name = 'Computer Science'
);

-- =====================================
-- 2. Test AUTO_INCREMENT and DEFAULT
-- =====================================

-- Department ID is generated automatically
-- Building will use the default if omitted

INSERT IGNORE INTO department (department_name)
VALUES ('Commerce');

SELECT * FROM department;

-- =====================================
-- 3. Test NOT NULL and UNIQUE
-- =====================================

INSERT IGNORE INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Alan', 'alan@example.com', 22, '2026-12-02', @dept_id);

-- Display student details
SELECT * FROM student;

-- =====================================
-- 4. Test CHECK constraint
-- =====================================

-- Valid age: 22
-- Invalid age: 15 (should fail if CHECK is enforced)

-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES
-- ('Test Student', 'test@example.com', 15,
--  '2026-12-02', @dept_id);

-- =====================================
-- 5. Test UNIQUE constraint
-- =====================================

-- Duplicate email should produce an error

-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES
-- ('Rahul', 'alan@example.com', 21,
--  '2026-12-02', @dept_id);

-- =====================================
-- 6. Test FOREIGN KEY constraint
-- =====================================

-- Invalid department ID should produce an error

-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES
-- ('Arun', 'arun@example.com', 22,
--  '2026-12-02', 9999);

-- =====================================
-- 7. Test COURSE constraints
-- =====================================

INSERT IGNORE INTO course
(course_name, course_code, credits, department_id)
VALUES
('Database Management Systems', 'MCA101', 4, @dept_id);

-- Display course details
SELECT * FROM course;

-- Invalid credits should fail if CHECK is enforced
-- INSERT INTO course
-- (course_name, course_code, credits, department_id)
-- VALUES
-- ('Test Course', 'MCA999', 10, @dept_id);

-- =====================================
-- 8. Display all table structures
-- =====================================

DESCRIBE department;

DESCRIBE student;

DESCRIBE course;

-- =====================================
-- 9. Display final records
-- =====================================

SELECT * FROM department;

SELECT * FROM student;

SELECT * FROM course;
