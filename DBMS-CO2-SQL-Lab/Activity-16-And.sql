/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 16
Topic        : AND Logical Operator
Purpose      : Retrieve records satisfying multiple
               conditions simultaneously.
Author       : Alan Sobin
Date         : 28-12-2026
--------------------------------------------------
*/

USE college_db;



-- 1. Display students whose CGPA is greater than 7.5
--    AND whose department is MCA
SELECT *
FROM Students
WHERE CGPA > 7.5
AND Department = 'MCA';


-- 2. Display students whose CGPA is greater than 8.0
--    AND who belong to Semester 2
SELECT *
FROM Students
WHERE CGPA > 8.0
AND Semester = 2;


-- 3. Display students from Kottayam
--    AND whose CGPA is greater than 7.0
SELECT *
FROM Students
WHERE City = 'Kottayam'
AND CGPA > 7.0;


-- 4. Display registrations whose status is Completed
--    AND whose score is greater than 70
SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;