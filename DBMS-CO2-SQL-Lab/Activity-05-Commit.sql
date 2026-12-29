/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 05
Topic        : COMMIT
Purpose      : Permanently Saving Changes Made
               During a Database Transaction
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

-- Activity 5: Transaction Management Using COMMIT

-- 1. Display the existing fee of a selected
-- training programme

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;


-- 2. Start a transaction

START TRANSACTION;


-- 3. Increase the programme fee by 500

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;


-- 4. Verify the updated fee before committing

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;


-- 5. Permanently save the changes

COMMIT;


-- 6. Verify that the updated fee remains available

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;