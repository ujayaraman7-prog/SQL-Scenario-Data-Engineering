
-- SQL PRACTICE: SELECT SCENARIO ASSIGNMENT
-- Database: de_practice
-- Table: employee

-- 1. Database setup
CREATE DATABASE IF NOT EXISTS de_practice;

USE de_practice;

SELECT DATABASE();

-- 2. Create Employee table
DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);

-- 3. Verify table structure
SHOW TABLES;
DESC employee;

-- 4. Insert sample records
INSERT INTO employee
(EmpId, EmpName, Department, salary, city)
VALUES
(101, 'John', 'IT', 50000, 'Chennai'),
(102, 'Mary', 'HR', 35000, 'Bangalore'),
(103, 'David', 'Finance', 60000, 'Hyderabad'),
(104, 'Sam', 'IT', 45000, 'Chennai'),
(105, 'Priya', 'HR', 40000, 'Madurai');

-- 5. Verify inserted records
SELECT * FROM employee;

-- Scenario 1 – Employee Directory Report
-- Business requirement: The HR department wants a complete
-- employee directory containing every column for all employees.

SELECT *
FROM employee;

-- Scenario 2 – Finance Salary Report
-- The Finance Manager needs employee names and salaries.

SELECT EmpName, salary
FROM employee;

-- Scenario 3 – Unique Department List
-- Display different departments without repeating names.

SELECT DISTINCT Department
FROM employee;

-- Scenario 4 – Unique Employee Cities
-- Display all unique cities where employees are located.

SELECT DISTINCT city
FROM employee;

-- Scenario 5 – Dashboard Preview Report
-- Display only the first three employee records.

SELECT *
FROM employee
LIMIT 3;
