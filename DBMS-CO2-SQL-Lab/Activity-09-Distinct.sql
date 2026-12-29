/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 09
Topic        : DISTINCT Keyword
Purpose      : Retrieve unique values and eliminate
               duplicate records from query results.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display unique departments from Students
SELECT DISTINCT Department
FROM Students;


-- 2. Display unique cities from Students
SELECT DISTINCT City
FROM Students;


-- 3. Display unique registration statuses
SELECT DISTINCT Status
FROM Registrations;


-- 4. Display unique semesters
SELECT DISTINCT Semester
FROM Students;


-- 5. Display unique combinations of Department and City
SELECT DISTINCT Department, City
FROM Students;


-- 6. Display the training programmes students registered for
SELECT DISTINCT ProgramID
FROM Registrations;