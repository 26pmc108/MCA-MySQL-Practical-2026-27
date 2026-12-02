
/*
Purpose:
Creates a Department table to maintain
college department information.

Constraints:
PRIMARY KEY, AUTO_INCREMENT,
NOT NULL, UNIQUE, DEFAULT
*/

USE college_db;

CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Display the table structure
DESCRIBE department;
