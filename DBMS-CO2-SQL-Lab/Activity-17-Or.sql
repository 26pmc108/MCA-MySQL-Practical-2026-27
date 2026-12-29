/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 17
Topic        : OR Logical Operator
Purpose      : Retrieve records satisfying at least
               one of multiple specified conditions.
Author       : Alan Sobin
Date         : 28-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display students belonging to MCA or MBA
SELECT *
FROM Students
WHERE Department = 'MCA'
OR Department = 'MBA';


-- 2. Display students from Kottayam or Idukki
SELECT *
FROM Students
WHERE City = 'Kottayam'
OR City = 'Idukki';


-- 3. Display students whose CGPA is greater than 8.5
--    OR whose semester is 4
SELECT *
FROM Students
WHERE CGPA > 8.5
OR Semester = 4;


-- 4. Display registrations whose status is Registered
--    OR Completed
SELECT *
FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';