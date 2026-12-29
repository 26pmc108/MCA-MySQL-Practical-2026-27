/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 08
Topic        : Arithmetic Operators
Purpose      : Perform arithmetic calculations
               using numeric columns in SQL.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display training programme fees increased by 500
SELECT
    ProgramName,
    Fee,
    Fee + 500 AS Increased_Fee
FROM TrainingPrograms;


-- 2. Display training programme fees increased by 10%
SELECT
    ProgramName,
    Fee,
    Fee + (Fee * 0.10) AS Fee_After_10_Percent_Increase
FROM TrainingPrograms;


-- 3. Display training programme fees after a 15% reduction
SELECT
    ProgramName,
    Fee,
    Fee - (Fee * 0.15) AS Fee_After_15_Percent_Reduction
FROM TrainingPrograms;


-- 4. Display CGPA multiplied by 10
SELECT
    StudentName,
    CGPA,
    CGPA * 10 AS CGPA_Multiplied_By_10
FROM Students;


-- 5. Display the difference between CGPA and 8
SELECT
    StudentName,
    CGPA,
    CGPA - 8 AS CGPA_Difference
FROM Students;


-- 6. Display registration scores increased by 5
SELECT
    RegistrationID,
    Score,
    Score + 5 AS Increased_Score
FROM Registrations;


-- 7. Display training programme fees after subtracting 1000
SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS Reduced_Fee
FROM TrainingPrograms;