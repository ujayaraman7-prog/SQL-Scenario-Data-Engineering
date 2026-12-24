use de_practice;
select database();
show tables;
desc employee;

/* Scenario 1 – Employee Directory Report
Business requirement: The HR department wants a complete employee directory containing every column for all employees.*/

select* from employee;

/* Scenario 2 – Finance Salary Report
The Finance Manager needs a report showing only employee names and their salaries.*/

select EmpName, salary
from employee;

/* Scenario 3 – Unique Department List
Business requirement:
The Administration team wants to know which different departments exist in the company, without repeating department names.*/

select distinct Department
from employee;

/* Scenario 4 – Unique Employee Cities
Business requirement:
The company is planning new branch offices and wants a list of all unique cities where employees are currently located.*/

select distinct city
from employee;

/* Scenario 5 – Dashboard Preview Report
A dashboard should initially show only a small preview of employee records instead of loading the entire table.
The result should display only the first three employee records from the Employee table as a preview.*/

select *
from employee
limit 3;
 

