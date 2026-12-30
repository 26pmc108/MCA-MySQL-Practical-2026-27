
# MCA MySQL Practical Repository
## CO2 – Module 2: DML Commands and Basic SELECT Statements

### Student Information
- **Name:** Alan Sobin
- **Register Number:** 26PMC108
- **Programme:** Master of Computer Applications (MCA)
- **Academic Year:** 2026–2027
- **Database:** MySQL
- **Session:** CO2 – Module 2

---

## About This Session

This session focuses on Data Manipulation Language (DML) commands and basic SQL SELECT statements using MySQL.

The practical exercises are based on a College Student Training and Placement Management System. They provide hands-on experience in inserting, updating, deleting, retrieving, and filtering records from relational database tables.

The activities use the `college_db` database and the following tables:

1. `Students`
2. `TrainingPrograms`
3. `Registrations`
4. `ScholarshipStudents`

---

## Learning Objectives

- Understand and perform DML operations.
- Insert, update, and delete records using SQL.
- Use subqueries in INSERT statements.
- Understand transaction control using COMMIT and ROLLBACK.
- Retrieve records using SELECT statements.
- Apply arithmetic and comparison operators.
- Use DISTINCT, BETWEEN, IN, ALL, and LIKE operators.
- Handle NULL values.
- Combine conditions using AND, OR, and NOT.
- Write combined SQL queries for practical scenarios.

---

## Practical Activities

### Part A – DML Commands

| No. | Activity | Description | Status |
|---|---|---|---|
| 01 | INSERT Commands | Insert student, training programme, and registration records. | Completed |
| 02 | UPDATE Commands | Modify student details, programme fees, scores, and registration status. | Completed |
| 03 | DELETE Commands | Delete selected registrations and verify remaining records. | Completed |
| 04 | INSERT Using Subquery | Insert eligible students into the scholarship table using a subquery. |  Completed |
| 05 | COMMIT Transaction | Perform database changes and permanently save them using COMMIT. | Completed |
| 06 | ROLLBACK Transaction | Perform database changes and undo them using ROLLBACK. | Completed |

### Part B – Basic SELECT Statements and Operators

| No. | Activity | Description | Status |
|---|---|---|---|
| 07 | Simple SELECT | Retrieve all records and selected columns from tables. | Completed |
| 08 | Arithmetic Operators | Perform calculations using SQL arithmetic operators. | Completed |
| 09 | DISTINCT | Retrieve unique values from selected columns. | Completed |
| 10 | Comparison Operators | Filter records using comparison operators. | Completed |
| 11 | BETWEEN Operator | Retrieve records within a specified range. | Completed |
| 12 | IN Operator | Retrieve records matching multiple specified values. | Completed |
| 13 | ALL Operator | Compare values against all values returned by a subquery. | Completed |
| 14 | LIKE Operator | Search records using pattern matching. | Completed |
| 15 | NULL Values | Identify and retrieve records containing NULL values. | Completed |
| 16 | AND Operator | Retrieve records satisfying multiple conditions. | Completed |
| 17 | OR Operator | Retrieve records satisfying at least one condition. | Completed |
| 18 | NOT Operator | Retrieve records that do not satisfy a condition. | Completed |
| 19 | Combined Queries | Combine multiple SQL conditions and operators. | Completed |
| 20 | Placement Challenge | Solve a consolidated placement management SQL challenge. | Completed |

---

## Database Structure

### 1. Students
Stores student information.

- StudentID – Primary Key
- StudentName
- Gender
- Department
- Semester
- CGPA
- City

### 2. TrainingPrograms
Stores details of training programmes.

- ProgramID – Primary Key
- ProgramName
- Trainer
- Fee
- Duration

### 3. Registrations
Stores student registration details for training programmes.

- RegistrationID – Primary Key
- StudentID – Foreign Key
- ProgramID – Foreign Key
- RegistrationDate
- Status
- Score

### 4. ScholarshipStudents
Stores information about students eligible for scholarships.

- StudentID – Primary Key
- StudentName
- Department
- CGPA

---

## Technologies Used

- MySQL
- MySQL Workbench
- SQL
- Git
- GitHub

---

## Repository Structure

```text
Session1_MYSQL_26pmc108/
│
├── 00_Setup_Tables.sql
├── Day-01-Insert.sql
├── Day-02-Update.sql
├── Day-03-Delete.sql
├── Day-04-Insert-Subquery.sql
├── Day-05-Commit.sql
├── Day-06-Rollback.sql
├── Day-07-Simple-Select.sql
├── Day-08-Arithmetic.sql
├── Day-09-Distinct.sql
├── Day-10-Comparison.sql
├── Day-11-Between.sql
├── Day-12-In.sql
├── Day-13-All.sql
├── Day-14-Like.sql
├── Day-15-Null.sql
├── Day-16-And.sql
├── Day-17-Or.sql
├── Day-18-Not.sql
├── Day-19-Combined-Queries.sql
├── Day-20-Placement-Challenge.sql
│
└── README.md
```

---

## Important Notes

- All activities are performed using the `college_db` database.
- Each activity is maintained in a separate SQL file.
- SQL comments are included to explain the purpose of queries.
- Verification SELECT statements are used to check the results of database operations.
- Primary key and foreign key constraints are maintained.
- Transaction-related activities demonstrate COMMIT and ROLLBACK operations.
- Activities should be executed in the appropriate order because some operations modify or delete records used by later activities.

---

## Learning Outcome

After completing these 20 activities, I will be able to perform essential database manipulation and retrieval operations using MySQL. I will also gain practical knowledge of SQL operators, subqueries, transaction management, and writing queries for real-world database applications.

---

**Submitted by:** Alan Sobin  
**Register Number:** 26PMC108  
**Programme:** MCA  
**Academic Year:** 2026–2027