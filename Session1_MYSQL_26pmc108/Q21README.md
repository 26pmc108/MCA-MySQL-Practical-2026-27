# Extended DDL Assignment – Written Answers

## Student Information

| Detail | Information |
|---|---|
| **Name** | Alan Sobin |
| **Register Number** | 26PMC108 |
| **Programme** | Master of Computer Applications (MCA) |
| **Academic Year** | 2026–2027 |
| **Subject** | Database Management System |
| **Topic** | Extended DDL – MySQL |

## Objective

The objective of this assignment is to understand and practise advanced Data Definition Language (DDL) operations in MySQL, including creating and dropping indexes, modifying table structures, truncating tables, and safely dropping database tables.

## Topics Covered

- CREATE INDEX and UNIQUE INDEX
- Composite Index
- DROP INDEX
- ALTER TABLE operations
- Adding, modifying, renaming and dropping columns
- CHECK constraints and DEFAULT values
- TRUNCATE TABLE
- DROP TABLE and DROP TABLE IF EXISTS
- Foreign Key constraints
- Difference between TRUNCATE and DELETE

## Q21. Why is ALTER TABLE better than DROP TABLE?

**Reason 1:** ALTER TABLE preserves existing data while modifying the table structure. DROP TABLE removes the entire table and its data.

**Reason 2:** ALTER TABLE is safer for production databases because it avoids unnecessarily removing the table and its relationships with other database objects.

### When is DROP TABLE acceptable?

DROP TABLE is acceptable when working with temporary or test tables that contain no important data and have no dependent relationships.

## Learning Outcomes

After completing this assignment, I can:

1. Create and remove indexes in MySQL.
2. Understand primary keys and unique indexes.
3. Modify existing table structures using ALTER TABLE.
4. Add and test CHECK constraints.
5. Understand the differences between TRUNCATE and DELETE.
6. Drop tables safely while considering foreign key constraints.
7. Perform database schema modifications using SQL commands.

## Tools Used

- MySQL Community Server
- MySQL Workbench
- SQL

## Conclusion

This assignment helped me understand advanced MySQL DDL operations and how to manage database structures safely. I also learned the importance of maintaining data integrity and using appropriate SQL commands when modifying database tables.

---

**Name:** Alan Sobin  
**Register Number:** 26PMC108  
**Academic Year:** 2026–2027