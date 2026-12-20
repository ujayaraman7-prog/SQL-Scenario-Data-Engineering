/* Scenario 1
You have joined an IT company as a Database Developer. The HR team wants to maintain employee information. 
Create an Employee table and insert the given records. Later, HR asks you to display all employee details. 
Question : Display all employee records. */

create database sql_data_engineering;
use sql_data_engineering;
select database();

# Create Employee table
create table Employee(
EmpID int,
EmpName varchar(50),
Department varchar(30),
Salary int
);

# Insert values
insert into Employee(EmpID, EmpName, Department, Salary)
values
(101, 'John', 'IT', 45000),
(102, 'Mary', 'HR', 35000),
(103, 'David', 'Finance', 55000),
(104, 'Sam', 'IT', 40000),
(105, 'Priya', 'HR', 38000);

# Display all employee records- DQL
select * from Employee;




