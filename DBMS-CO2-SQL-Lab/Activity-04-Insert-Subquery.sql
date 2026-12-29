/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 04
Topic        : INSERT INTO ... SELECT
Purpose      : Inserting Eligible Students into the
               ScholarshipStudents Table Using
               Subqueries Based on CGPA
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

-- Activity 4: Inserting Records Using a Subquery

-- 1. Insert all eligible students into ScholarshipStudents
-- Eligibility criterion: CGPA >= 8.0

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT
    StudentID,
    StudentName,
    Department,
    CGPA
FROM Students
WHERE CGPA >= 8.0;

-- 2. Display all records in ScholarshipStudents

SELECT * FROM ScholarshipStudents;


-- 3. Update the CGPA of one student in Students
-- so that the student becomes eligible

UPDATE Students
SET CGPA = 8.5
WHERE StudentID = 105;

-- Verify the updated CGPA

SELECT * FROM Students
WHERE StudentID = 105;


-- 4. Execute another INSERT statement using a subquery
-- to add newly eligible students

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT
    StudentID,
    StudentName,
    Department,
    CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN (
    SELECT StudentID
    FROM ScholarshipStudents
);

-- 5. Verify the scholarship table

SELECT * FROM ScholarshipStudents;