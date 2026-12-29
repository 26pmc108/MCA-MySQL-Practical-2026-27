/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 07
Topic        : Simple SELECT Statements
Purpose      : Retrieve all records, selected
               columns, and display column aliases.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;


-- 1. Display all records from Students
SELECT * FROM Students;


-- 2. Display all records from TrainingPrograms
SELECT * FROM TrainingPrograms;


-- 3. Display all records from Registrations
SELECT * FROM Registrations;


-- 4. Display selected columns from Students
SELECT StudentName, Department, CGPA
FROM Students;


-- 5. Display selected columns from TrainingPrograms
SELECT ProgramName, Fee, Duration
FROM TrainingPrograms;


-- 6. Display selected columns from Registrations
SELECT RegistrationID, StudentID, ProgramID, Status
FROM Registrations;


-- 7. Display student details using column aliases
SELECT
    StudentName AS `Student Name`,
    CGPA AS `Academic Score`
FROM Students;