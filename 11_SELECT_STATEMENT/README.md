SQL – SELECT Statement

1. Topic Overview

The SELECT statement is used to retrieve data from one or more database tables.

2. Learning Objectives

Retrieve all columns using SELECT *.

Retrieve specific columns from a table.

Understand duplicate values in query results.

Apply SELECT statements to business reporting requirements.

Understand column pruning in Data Engineering.

3. Basic SQL Syntax

SELECT column_name
FROM table_name;

To retrieve all columns:

SELECT *
FROM Employee;

To retrieve specific columns:

SELECT EmpID, EmpName, Salary
FROM Employee;

4. Practical Scenarios

Employee Directory Report – retrieve all employee details.

Finance Salary Report – retrieve employee names and salaries.

Unique Department List – retrieve distinct departments.

Unique Employee Cities – retrieve distinct cities.

Dashboard Preview – retrieve a limited number of employee records.

5. Data Engineering Application

In production ETL pipelines, selecting only the required columns is generally recommended.

This practice is known as column pruning. It reduces unnecessary data transfer and downstream processing overhead.

Example:

SELECT EmpID, EmpName, Department
FROM Employee;

6. Assignment File

SELECT_Scenario_Assignment.sql

7. Tools Used

MySQL 8.0

MySQL Workbench

GitHub
