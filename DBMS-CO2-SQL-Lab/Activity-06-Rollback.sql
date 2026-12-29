/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 06
Topic        : Transaction Management - ROLLBACK
Purpose      : Demonstrate how to undo uncommitted
               changes and permanently save changes
               using COMMIT.
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- 1. Display the current fee of the training programme
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;


-- 2. Start a transaction and update the fee incorrectly
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 99999
WHERE ProgramID = 202;


-- 3. Display the modified fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;


-- 4. Roll back the incorrect update
ROLLBACK;


-- 5. Verify that the original fee has been restored
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;


-- 6. Perform another update and permanently save it
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 300
WHERE ProgramID = 202;

COMMIT;


-- Verify the permanently saved fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;