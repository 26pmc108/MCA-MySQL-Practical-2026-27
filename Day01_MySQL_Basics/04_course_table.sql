
/*
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Course Table Creation
Purpose  : Creates a Course table with constraints
Author   : Alan Sobin
*/

-- Select the database
USE college_db;

-- Create Course table
CREATE TABLE IF NOT EXISTS course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE NOT NULL,

    credits INT CHECK (credits BETWEEN 1 AND 6),

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Display table structure
DESCRIBE course;

-- Display all courses
SELECT * FROM course;
