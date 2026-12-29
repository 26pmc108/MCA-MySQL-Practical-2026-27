/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 20
Topic        : Consolidated Placement Challenge
Purpose      : Practising DML commands, SELECT queries,
               subqueries, logical operators and
               transaction control statements.
Author       : Alan sobin
Date         : 28-12-2026
--------------------------------------------------
*/

USE college_db;

-- 1. Display all students belonging to MCA and MBA.
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA');


-- 2. Identify students with CGPA above 8.0.
SELECT *
FROM Students
WHERE CGPA > 8.0;


-- 3. Identify students whose CGPA is higher than
--    every student in the BCA department.
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- 4. Display students from Kottayam, Idukki
--    and Ernakulam.
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 5. Display students whose names start with A
--    and whose CGPA is above 7.0.
SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;


-- 6. Display students with CGPA between 7 and 9,
--    excluding students from Kottayam.
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


-- 7. Display registrations with Completed status
--    and a score above 75.
SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 75;


-- 8. Display registrations that have not received scores.
SELECT *
FROM Registrations
WHERE Score IS NULL;


-- 9. Calculate the training fee after a 10% discount.
--    This query displays the discounted fee without
--    changing the original Fee values.
SELECT
    ProgramID,
    ProgramName,
    Fee AS OriginalFee,
    Fee * 0.90 AS DiscountedFee
FROM TrainingPrograms;


-- 10. Insert eligible students with CGPA >= 8.0
--     into ScholarshipStudents without duplicates.
INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT
    S.StudentID,
    S.StudentName,
    S.Department,
    S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);


-- 11. Update the status of selected registrations.
--     Changes registrations currently marked Registered.
UPDATE Registrations
SET Status = 'Completed'
WHERE Status = 'Registered';


-- 12. Delete registrations with Cancelled status.
DELETE FROM Registrations
WHERE Status = 'Cancelled';


-- 13. Demonstrate COMMIT.
--     This fee increase is permanent after COMMIT.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 100
WHERE ProgramID = 203;

COMMIT;


-- 14. Demonstrate ROLLBACK.
--     The temporary fee change will be cancelled.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;

ROLLBACK;