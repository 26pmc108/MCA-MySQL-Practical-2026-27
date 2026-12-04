# College Database – Day 01 Follow-up Session

## Overview

This practical focuses on managing and querying the `college_db` database using MySQL. It builds upon the previous college database practical by adding department, student, and course records, modifying student data and table structures, and practising filtering, aggregation, grouping, and joins.

## Technologies Used

- MySQL 8.0
- MySQL Workbench
- SQL

## Database Tables

The practical uses three tables:

| Table | Description |
|---|---|
| `department` | Stores department details |
| `student` | Stores student information |
| `course` | Stores course information |

The SQL file uses the following course columns: `course_id`, `course_name`, `course_code`, `credits`, and `department_id`.

## Practical Exercises

### Part A: Populating the Database

- Insert the `Science` and `Arts` departments.
- Insert additional student records: Priya Sharma, Rahul Nair, Meera Joseph, and Amit Singh.
- Insert course records: BSc Computer Science, BCom, and BA English.
- Display the records from the department, student, and course tables.

### Part B: Modifying Data (UPDATE & DELETE)

- Update the department of the student with `student_id = 1` to the department named `Commerce`.
- Delete the student with `student_id = 10`.
- The original exercise also asks for a 10% course-fee increase and a foreign-key safe-delete test for the Science department. These two operations are not included as executable statements in the supplied SQL file.

### Part C: Altering Table Structure (ALTER TABLE)

- Add a `phone_number` column of type `VARCHAR(15)` to the student table.
- Modify `student_name` from `VARCHAR(60)` to `VARCHAR(100)`.
- Drop the `building` column from the department table.

### Part D: Querying Data

- Filter students older than 20 who belong to department ID 1 using `WHERE` and `AND`.
- Find email addresses ending with `@gmail.com` using `LIKE`.
- Sort students by `admission_date` in descending order using `ORDER BY`.
- Count the total number of students using `COUNT()`.
- Calculate the average student age using `AVG()`.
- Count students in each department using `GROUP BY`.
- Retrieve student names, email addresses, and department names using `INNER JOIN`.

## SQL Concepts Covered

| Category | Commands / Concepts |
|---|---|
| DML | `INSERT`, `UPDATE`, `DELETE` |
| DDL | `ALTER TABLE`, `ADD COLUMN`, `MODIFY COLUMN`, `DROP COLUMN` |
| DQL | `SELECT`, `WHERE`, `LIKE`, `ORDER BY` |
| Aggregate Functions | `COUNT()`, `AVG()` |
| Grouping | `GROUP BY` |
| Joins | `INNER JOIN` |
| Constraints | `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` |
| Referential Integrity | Foreign-key restrictions on related records |

## Execution Instructions

1. Open MySQL Workbench.
2. Connect to the local MySQL server.
3. Select the `college_db` database.
4. Open `Session1_Followup_26PMC108.sql`.
5. Check that the department IDs used in the INSERT statements exist and refer to the intended departments.
6. Check that `student_id = 1` is the student you intend to move to Commerce and `student_id = 10` is the student you intend to delete.
7. Remove the standalone hyphen line in the SQL file before execution; it is not a valid SQL statement.
8. Execute the SQL statements in order, preferably one section at a time.
9. Verify the results using the SELECT and DESCRIBE statements.

## Important Notes

- Execute the INSERT statements only once to avoid duplicate department names, email addresses, and course codes.
- Verify department IDs before inserting students and courses because of foreign-key constraints. The supplied course INSERT uses department ID `5` for BA English; confirm that this department ID exists.
- Check the student IDs before executing UPDATE and DELETE statements. The supplied SQL uses `student_id = 1` for the update and `student_id = 10` for the delete.
- The supplied SQL comments identify the update target as “Alan” and the delete target as “Amit Singh”; verify that the numeric IDs match those students in your database.
- The current course table shown for this practical does not contain `fee`, `duration`, or `status` columns. Therefore, the 10% fee update from the exercise description cannot run against this table unless its structure is changed.
- A department referenced by a student or course normally cannot be deleted while the foreign-key reference exists.
- The SQL file adds `phone_number` and drops `building`. Run these ALTER TABLE statements only once unless you first restore the original table structure.
- MySQL Safe Update Mode may restrict UPDATE and DELETE operations depending on the Workbench settings and the conditions used.

## Learning Outcomes

After completing this practical, students should be able to:

1. Insert additional department, student, and course records.
2. Update and delete records using conditions.
3. Modify existing database table structures using `ALTER TABLE`.
4. Retrieve filtered and sorted records.
5. Perform aggregate calculations using `COUNT()` and `AVG()`.
6. Group records using `GROUP BY`.
7. Retrieve related information using `INNER JOIN`.
8. Understand the importance of primary keys, foreign keys, and referential integrity.

## File Information

| Property | Details |
|---|---|
| Practical | Day 01 – Follow-up Session |
| SQL File | `Session1_Followup_26PMC108.sql` |
| Database | `college_db` |
| DBMS | MySQL 8.0 |
| Interface | MySQL Workbench |
