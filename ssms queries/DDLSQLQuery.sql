--DDL:
--database:Create, alter ,drop
--tables:Create, alter ,rename , truncate, drop

--Database----------------:------------
-- Create database
CREATE DATABASE HAJERA;

-- Use database
USE HAJERA;


-- Show all databases
SELECT name FROM sys.databases;


-- Rename database to University
ALTER DATABASE HAJERA MODIFY NAME = UNI;
--note when you are inside rishi database you cant rename the database
--you need to select master in database and use above query to change the name

-- Show databases again
SELECT name FROM sys.databases;

-- Use database
USE UNI;

--tables----------------:------------
--create table
CREATE TABLE Student (
    ID INT,
    Name VARCHAR(50),
    Age INT,
    City VARCHAR(50)
);

--Check table structure along with datatypes 
EXEC sp_help 'Student';

--Show all tables
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE';
SELECT name FROM sys.tables;

-- Add column
ALTER TABLE Student ADD Marks INT;

-- Modify column
ALTER TABLE Student ALTER COLUMN Name VARCHAR(100);

-- Drop column
ALTER TABLE Student DROP COLUMN Age;

-- Rename column
EXEC sp_rename 'Student.Name', 'StudentName', 'COLUMN';

-- Rename table
EXEC sp_rename 'Student', 'Students';

-- Delete all records
TRUNCATE TABLE Students;

-- Delete table
DROP TABLE Students;

















--Show a single table
SELECT * FROM Student;


--TO DROP A DATABSE USE MASTER AS CURRENT DATABASE AND THENE DELETE IT
USE MASTER;
DROP DATABASE UNI;


