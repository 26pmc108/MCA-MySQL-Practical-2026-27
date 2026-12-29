/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 15
Topic        : IS NULL and IS NOT NULL
Purpose      : Identify records containing NULL
               and NOT NULL values.
Author       : Alan Sobin
Date         : 28-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display students whose City is NULL
SELECT *
FROM Students
WHERE City IS NULL;


-- 2. Display students whose City is NOT NULL
SELECT *
FROM Students
WHERE City IS NOT NULL;


-- 3. Display registrations whose Score is NULL
SELECT *
FROM Registrations
WHERE Score IS NULL;


-- 4. Display registrations whose Score is NOT NULL
SELECT *
FROM Registrations
WHERE Score IS NOT NULL;


-- 5. Display students whose CGPA is NULL
SELECT *
FROM Students
WHERE CGPA IS NULL;