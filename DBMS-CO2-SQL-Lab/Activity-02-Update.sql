/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 2
Topic        :  Updating existing records
Purpose      :  use UPDATE, SET, WHERE, arithmetic expressions
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/
USE college_db;

-- Activity 2: Updating Existing Records

-- 1. Change the city of a student whose StudentID is specified

UPDATE Students
SET City = 'Kochi'
WHERE StudentID = 102;

SELECT * FROM Students
WHERE StudentID = 102;

-- 2. Update the CGPA of a particular student

UPDATE Students
SET CGPA = 7.10
WHERE StudentID = 104;

SELECT StudentID, StudentName, CGPA;

-- 3. Increase the fee of a selected training programme by 10%

UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

-- 4. Change the status of a student's registration -- from Registered to Completed


UPDATE Registrations
SET Status = 'Completed',
    Score = 72
WHERE RegistrationID = 302;

SELECT *
FROM Registrations
WHERE RegistrationID = 302;

-- 5. Increase all existing scores for students registered in ProgramID 201 by 5.

UPDATE Registrations
SET Score = Score + 5
WHERE ProgramID = 201
AND Score IS NOT NULL;

SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE ProgramID = 201;

-- 6. Change the status of every registration for Web Development to Registered.

UPDATE Registrations
SET Status = 'Registered'
WHERE ProgramID = 204;

SELECT *
FROM Registrations
WHERE ProgramID = 204;

-- 7.: Final verification

SELECT * FROM Students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;