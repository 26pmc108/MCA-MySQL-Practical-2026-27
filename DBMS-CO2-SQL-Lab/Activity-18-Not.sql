/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 18
Topic        : NOT Logical Operator
Purpose      : Retrieve records that do not satisfy
               specified conditions.
Author       : Alan Sobin
Date         : 28-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display students who do NOT belong to MCA
SELECT *
FROM Students
WHERE NOT Department = 'MCA';


-- 2. Display registrations whose status is NOT Cancelled
SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';


-- 3. Display students whose CGPA is NOT between 6.0 and 8.0
SELECT *
FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;


-- 4. Display students who are NOT from Kottayam or Idukki
SELECT *
FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');


-- 5. Display training programmes whose fees are NOT
--    between 3000 and 8000
SELECT *
FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;