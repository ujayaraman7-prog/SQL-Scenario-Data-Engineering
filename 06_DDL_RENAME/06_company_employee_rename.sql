/*Scenario 6 - Company Database
The company wants to rename its existing Employee table to Staff.*/

# Create and select the database
create database Company;
use Company;
select database();

# Create table Employee
create table Employee(
EmpID int,
EmpName varchar(30),
Salary int
);

# Insert the assignment records
insert into Employee (EmpID, EmpName, Salary)
values
(101, 'John', 45000),
(102, 'Mary', 35000),
(103, 'David', 50000),
(104, 'Sam', 42000),
(105, 'Priya', 39000);

# Display the records
select * from Employee;

# Question-- Rename the Employee table to Staff.

Rename table Employee
to Staff;

select * from Staff;
desc staff;

show tables;
