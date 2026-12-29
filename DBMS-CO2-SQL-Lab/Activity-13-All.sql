/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 13
Topic        : ALL Operator with Subqueries
Purpose      : Compare values against all values
               returned by a subquery.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display students whose CGPA is greater than
--    ALL CGPA values of students in the BCA department
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- 2. Display registrations whose score is greater than
--    ALL scores of registrations in ProgramID 201
SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 201
      AND Score IS NOT NULL
);


-- 3. Display training programmes whose fee is greater than
--    ALL fees of programmes conducted by John Mathew
SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);