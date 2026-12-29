/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 03
Topic        : DELETE
Purpose      : Deleting Specific Registrations,
               Cancelled Records and Programme
               Registrations
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 3: Deleting Records


-- 1. Delete a registration using its RegistrationID

DELETE FROM Registrations
WHERE RegistrationID = 312;

-- Verify the deletion

SELECT *
 FROM Registrations
WHERE RegistrationID = 312;


-- 2. Delete all cancelled registrations

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify the deletion

SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- 3. Delete registrations belonging to a particular
-- training programme

DELETE FROM Registrations
WHERE ProgramID = 204;

-- Verify the deletion

SELECT * 
FROM Registrations
WHERE ProgramID = 204;


-- 4. Verify that the intended records have been deleted

SELECT * FROM Registrations
ORDER BY RegistrationID;


-- 5. Attempt to delete a student who has an associated
-- registration. Observe referential integrity constraints.

DELETE FROM Students
WHERE StudentID = 101;

-- Verify whether the student still exists

SELECT * FROM Students
WHERE StudentID = 101;