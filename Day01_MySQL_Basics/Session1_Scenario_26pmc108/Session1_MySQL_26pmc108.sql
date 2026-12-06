
/*
Assignment : Individual Assignment
Topic      : Library Database
Database   : library_db
Author     : Alan Sobin
Register No: Your Register Number
*/

/* STEP 1: Create Database */

CREATE DATABASE library_db;


/* STEP 2: Select Database */

USE library_db;


/* STEP 3: Create BOOK Table */

CREATE TABLE BOOK
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(20) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);


/* STEP 4: Create MEMBER Table */

CREATE TABLE `MEMBER`
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);


/* STEP 5: Display All Tables */

SHOW TABLES;


/* STEP 6: Describe BOOK Table */

DESCRIBE BOOK;


/* STEP 7: Describe MEMBER Table */

DESCRIBE `MEMBER`;
