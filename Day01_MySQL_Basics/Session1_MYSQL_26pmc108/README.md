# Session 13A – Extended DDL Assignment

## MySQL Practical – MCA 2026–2027

## Student Information

| Detail | Information |
|---|---|
| **Name** | Alan Sobin |
| **Register Number** | 26PMC108 |
| **Programme** | Master of Computer Applications (MCA) |
| **Academic Year** | 2026–2027 |
| **Subject** | Database Management System |
| **Session** | 13A – Extended DDL Assignment |
| **Database** | college_db and library_db |

---

## 1. Objective

The objective of this practical session is to understand and implement advanced Data Definition Language (DDL) operations in MySQL.

This session focuses on creating and managing indexes, modifying existing table structures, using TRUNCATE and DROP commands, and understanding the importance of foreign key constraints and database integrity.

## 2. Topics Covered

### Part A – CREATE INDEX

- Creating a normal index using `CREATE INDEX`.
- Creating a UNIQUE index.
- Creating a composite index.
- Displaying indexes using `SHOW INDEX`.
- Removing indexes using `DROP INDEX`.
- Understanding PRIMARY KEY and UNIQUE index differences.

### Part B – ALTER TABLE

- Adding new columns using `ADD COLUMN`.
- Modifying column definitions using `MODIFY COLUMN`.
- Changing column positions using `AFTER`.
- Renaming columns using `RENAME COLUMN`.
- Adding CHECK constraints.
- Setting DEFAULT values.
- Dropping existing columns.
- Renaming tables using `RENAME TO`.

### Part C – TRUNCATE TABLE

- Creating a copy of an existing table.
- Inserting records into the copied table.
- Removing all records using `TRUNCATE TABLE`.
- Verifying the number of remaining records.
- Understanding the differences between TRUNCATE and DELETE.
- Understanding foreign key restrictions on TRUNCATE.

### Part D – DROP TABLE

- Creating temporary test tables.
- Inserting sample records.
- Removing tables using `DROP TABLE`.
- Using `DROP TABLE IF EXISTS`.
- Understanding foreign key restrictions when dropping parent tables.

### Part E – Integrated Library Database Challenge

- Listing database tables using `SHOW TABLES`.
- Displaying table structures using `DESCRIBE`.
- Creating an index on the book title.
- Adding and renaming columns.
- Resetting the book table using `TRUNCATE`.
- Verifying the row count after truncation.

---

## 3. SQL Files Included

The practical exercises are organised into separate SQL files for easy execution and understanding.

| File Name | Description |
|---|---|
| `01_part_A_indexes.sql` | CREATE INDEX, UNIQUE INDEX, composite index and DROP INDEX |
| `02_part_B_alter_table.sql` | ALTER TABLE operations |
| `03_part_C_truncate.sql` | TRUNCATE TABLE and comparison with DELETE |
| `04_part_D_drop_table.sql` | DROP TABLE and foreign key constraints |
| `05_part_E_library_db.sql` | Integrated library database challenge |
| `README.md` | Session documentation |

---

## 4. Important SQL Commands Practised

| SQL Command | Purpose |
|---|---|
| `CREATE INDEX` | Creates an index on a table column |
| `CREATE UNIQUE INDEX` | Creates an index that prevents duplicate values |
| `SHOW INDEX` | Displays indexes of a table |
| `DROP INDEX` | Removes an index |
| `ALTER TABLE` | Modifies an existing table |
| `ADD COLUMN` | Adds a new column |
| `MODIFY COLUMN` | Changes a column definition |
| `RENAME COLUMN` | Renames an existing column |
| `DROP COLUMN` | Removes a column |
| `TRUNCATE TABLE` | Removes all records while preserving table structure |
| `DROP TABLE` | Deletes an entire table |
| `DROP TABLE IF EXISTS` | Drops a table only if it exists |
| `DESCRIBE` | Displays table structure |
| `SHOW TABLES` | Displays tables in the selected database |

---

## 5. Important Concepts Learned

### Indexing

Indexes improve data retrieval efficiency. UNIQUE indexes prevent duplicate values, while composite indexes contain multiple columns.

### ALTER TABLE

ALTER TABLE allows modifications to an existing table without unnecessarily dropping and recreating it.

### TRUNCATE vs DELETE

- TRUNCATE removes all records and resets AUTO_INCREMENT in MySQL.
- DELETE can remove selected records using a WHERE condition.
- TRUNCATE generally cannot be rolled back, whereas DELETE can be rolled back within a suitable active InnoDB transaction.

### DROP TABLE

DROP TABLE permanently removes a table and its data. Foreign key relationships must be considered before dropping a referenced table.

---

## 6. Q20 – Resetting the Book Table

The `TRUNCATE TABLE` command was used to remove all records from the book table while preserving its structure.

```sql
USE library_db;

TRUNCATE TABLE book;

SELECT COUNT(*) AS total_books
FROM book;
```

Expected row count: **0**

TRUNCATE is preferable in this exercise because it removes all records and automatically resets the AUTO_INCREMENT counter to its initial value in MySQL.

---

## 7. Q21 – Why ALTER TABLE Is Better Than DROP TABLE

**Reason 1 – Data Preservation:**

ALTER TABLE modifies the existing table structure without intentionally deleting existing records. DROP TABLE removes the entire table and its data.

**Reason 2 – Database Integrity:**

ALTER TABLE is generally safer in production databases because it avoids unnecessarily removing existing tables and their relationships with other database objects.

**When is DROP TABLE acceptable?**

Dropping and recreating a table is acceptable when working with temporary or testing tables that contain no important data and have no dependent relationships.

---

## 8. Tools and Technologies Used

- **MySQL Community Server** – Database management system.
- **MySQL Workbench** – SQL development and database interface.
- **SQL** – Database definition and manipulation language.
- **Git and GitHub** – Version control and practical repository management.

---

## 9. Learning Outcomes

After completing this practical session, I am able to:

1. Create, display and remove indexes in MySQL.
2. Understand PRIMARY KEY, UNIQUE and composite indexes.
3. Modify table structures using ALTER TABLE.
4. Add, modify, rename and drop columns.
5. Apply CHECK constraints and DEFAULT values.
6. Understand TRUNCATE and DELETE operations.
7. Safely drop tables while considering foreign key constraints.
8. Reset a table for fresh testing without dropping its structure.
9. Understand the importance of database integrity and safe schema modifications.

---

## 10. Conclusion

This practical session provided hands-on experience with advanced MySQL DDL operations. I learned how to manage indexes, modify existing table structures, truncate tables and drop database objects safely.

The exercises also helped me understand the importance of foreign key constraints, data preservation and database integrity when performing schema modifications in real-world database applications.

---

**Name:** Alan Sobin  
**Register Number:** 26PMC108  
**Programme:** MCA  
**Academic Year:** 2026–2027