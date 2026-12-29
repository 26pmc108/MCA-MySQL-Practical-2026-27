/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 1
Topic        : Inserting Records into Tables
Purpose      : Inserting student, training programme
               and registration details
Author       : Alan Sobin
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 1: Insert student records

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Ananya Thomas', 'Female', 'MCA', 2, 8.70, 'Kottayam'),
(102, 'Rahul Nair', 'Male', 'MBA', 4, 7.80, 'Idukki'),
(103, 'Meera Joseph', 'Female', 'BCA', 3, 8.20, 'Ernakulam'),
(104, 'Arjun Menon', 'Male', 'MCA', 2, 6.40, 'Kottayam'),
(105, 'Sneha Roy', 'Female', 'MBA', 4, 9.10, 'Thrissur'),
(106, 'Akhil Das', 'Male', 'BCA', 3, 7.80, 'Idukki'),
(107, 'Nisha George', 'Female', 'MCA', 1, 8.00, 'Kochi'),
(108, 'Vivek Kumar', 'Male', 'BCA', 2, 5.80, 'Ernakulam'),
(109, 'Anu Mathew', 'Female', 'MBA', 3, 7.20, NULL),
(110, 'Alan Thomas', 'Male', 'MCA', 4, 8.50, 'Kottayam');

SELECT * FROM Students;

-- Insert training programme records

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Python Programming', 'John Mathew', 6000, 6),
(202, 'Java Full Stack', 'Priya Menon', 8000, 8),
(203, 'Data Analytics', 'John Mathew', 4500, 5),
(204, 'Web Development', 'Anil Kumar', 3000, 4);

SELECT * FROM TrainingPrograms;

-- Insert student registration records

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-06-01', 'Completed', 88),
(302, 102, 202, '2026-06-02', 'Registered', NULL),
(303, 103, 203, '2026-06-03', 'Completed', 76),
(304, 104, 201, '2026-06-04', 'Cancelled', 40),
(305, 105, 202, '2026-06-05', 'Completed', 92),
(306, 106, 204, '2026-06-06', 'Registered', NULL),
(307, 107, 203, '2026-06-07', 'Completed', 81),
(308, 108, 204, '2026-06-08', 'Cancelled', 35),
(309, 109, 201, '2026-06-09', 'Registered', NULL),
(310, 110, 202, '2026-06-10', 'Completed', 85),
(311, 101, 204, '2026-06-11', 'Registered', NULL),
(312, 103, 201, '2026-06-12', 'Completed', 79);

SELECT * FROM Registrations;

SELECT COUNT(*) AS Total_Students
FROM Students;

SELECT COUNT(*) AS Total_Programs
FROM TrainingPrograms;

SELECT COUNT(*) AS Total_Registrations
FROM Registrations;