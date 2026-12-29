/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 11
Topic        : BETWEEN Operator
Purpose      : Retrieve records within specified
               numeric ranges using BETWEEN.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display students whose CGPA is between 7 and 8.5
SELECT *
FROM Students
WHERE CGPA BETWEEN 7 AND 8.5;


-- 2. Display students whose CGPA is between 6 and 7.5
SELECT *
FROM Students
WHERE CGPA BETWEEN 6 AND 7.5;


-- 3. Display training programmes with fees between 3000 and 8000
SELECT *
FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;


-- 4. Display registrations with scores between 60 and 80
SELECT *
FROM Registrations
WHERE Score BETWEEN 60 AND 80;


-- 5. Display students studying in semesters between 2 and 4
SELECT *
FROM Students
WHERE Semester BETWEEN 2 AND 4;