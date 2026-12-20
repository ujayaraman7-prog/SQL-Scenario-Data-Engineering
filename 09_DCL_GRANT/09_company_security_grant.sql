/* Scenario 9 - Company Security
A new employee named Student1 has joined the reporting team.
The manager wants the employee to view employee details but should not modify any records.*/

# check whether Student1 already exists in your MySQL environment.

SELECT user, host
FROM mysql.user
WHERE user = 'Student1';

# Create the MySQL user

create user 'Student1'@'localhost'
identified by 'Techpanda@123';

SELECT user, host
FROM mysql.user
WHERE user = 'Student1';

# Create and select the database
create database ABC;
use ABC;
select database();

# Create table Employee1
create table Employee1(
EmpID int,
EmpName varchar(30),
Salary int
);

# Insert the assignment records
insert into Employee1 (EmpID, EmpName, Salary)
values
(101, 'John', 45000),
(102, 'Mary', 35000),
(103, 'David', 50000),
(104, 'Sam', 42000),
(105, 'Priya', 39000);

# Display the records
select * from Employee1;

# Question-- Give Student1 permission to view the Employee table only.

grant select
on ABC.Employee1
to 'Student1'@'localhost';

#verify Student1's permissions using:
SHOW GRANTS FOR 'Student1'@'localhost';


