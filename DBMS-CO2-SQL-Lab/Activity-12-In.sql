/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 12
Topic        : IN Operator
Purpose      : Retrieve records matching any value
               from a specified list.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display students belonging to MCA, MBA or BCA departments
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');


-- 2. Display students from Kottayam, Idukki or Ernakulam
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 3. Display registrations with Registered or Completed status
SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');


-- 4. Display training programmes conducted by John Mathew or Anil Kumar
SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anil Kumar');


-- 5. Display students studying in semesters 2, 3 or 4
SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);