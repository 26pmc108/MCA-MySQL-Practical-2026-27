/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 19
Topic        : Combining Logical Operators
Purpose      : Combine AND, OR, NOT and comparison
               operators to retrieve records using
               multiple conditions.
Author       : Alan Sobin
Date         : 28-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display MCA students whose CGPA is greater than 8.0
--    and who are in Semester 2 or Semester 4
SELECT *
FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);


-- 2. Display students belonging to MCA or MBA
--    and having CGPA greater than 7.5
SELECT *
FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;


-- 3. Display registrations that are either Completed
--    with score greater than 70 OR Registered
--    with score greater than 80
SELECT *
FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);


-- 4. Display students who are NOT from Kottayam
--    and have CGPA greater than 7.0
SELECT *
FROM Students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;


-- 5. Display students whose CGPA is between 7.0 and 9.0
--    and who belong to either MCA or MBA
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');