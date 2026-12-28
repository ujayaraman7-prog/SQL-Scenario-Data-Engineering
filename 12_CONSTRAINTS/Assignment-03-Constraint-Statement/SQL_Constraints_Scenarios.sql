/* Scenario-Based Interview Questions – CONSTRAINTS
Scenario 1: Employee Registration System
A company is developing an Employee Registration System.
Every employee should have a unique Employee ID and Email ID.
During testing, one employee tries to register using an Email ID that already exists in the database.*/

use de_practice;

-- Table Creation

CREATE TABLE Employee_Const
(
    EmpID INT PRIMARY KEY,
    Email VARCHAR(50) UNIQUE,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Phone_no INT
);

-- Insert Values

INSERT INTO Employee_Const (EmpID, Email, EmpName, Department, Salary)
VALUES
(101, 'ravi@gmail.com', 'Ravi', 'IT', 9876543210),
(102, 'meena@gmail.com', 'Meena', 'HR', 9876543211);

select * from Employee_Const;

/* Interview Question:
Which SQL Constraint should be implemented to prevent duplicate Email IDs, and why?
Ans-Unique constraint*/

-- to check if unique constraint prevents inserting duplicate records
INSERT INTO Employee_Const
VALUES
(103, 'ravi@gmail.com', 'Kumar', 'Finance', 30000);

select * from Employee_Const;


/* Scenario 2: Online Shopping Application
An order can be created only if the Customer already exists in the Customer table.
During testing, a developer attempts to insert an order for a Customer ID that is not available in the Customer table.
Interview Question
Which SQL Constraint should be used to enforce this business rule?
ans- Foreign key*/

-- Create Customer table
create table customer_const
(
customerID int primary key,
customername varchar(50)
);

-- Insert customer record
insert into customer_const
values
(201, 'Ravi'),
(202, 'Meena');

select * from customer_const;

-- Create order table

create table orders_const
(
orderid int primary key,
customerid int,
productid varchar(10),
orderdate date,

foreign key (customerid)
references customer_const (customerID)
);

-- Insert records

insert into orders_const (orderid, customerid, productid, orderdate)
values
(1001, 201, 'P101', '2026-07-01'),
(1002, 202, 'P102', '2026-07-02');

select * from orders_const;

-- checking the foregin constraint
insert into orders_const (orderid, customerid, productid, orderdate)
values
(1003, 999, 'P103', '2026-07-03');

select * from orders_const;

/* Scenario 3: College Student Admission System
The college has decided that every student must provide their name during admission.
While entering records, a staff member leaves the Student Name field empty.
Interview Question
Which SQL Constraint should be applied to ensure that every student record contains a Student Name?
Ans-- Not Null*/

-- Create table
use de_practice;

create table student_const
(
studentid int,
studentname varchar(50) not null,
age int,
course varchar(30)
);

-- Insert values
insert into student_const (StudentID, StudentName, Age, Course)
values
(101, 'Arjun', 20, 'BCA'),
(102, 'Divya', 19, 'B.Sc');

select * from student_const;

-- check not null constraint

insert into student_const (StudentID, StudentName, Age, Course)
values
(103, Null, 21, 'BCA');

SELECT * FROM Student_Const;

/* Scenario 4: Banking Account Management
The bank allows only two account types: Savings and Current.
During data entry, an employee enters the Account Type as "Personal".
Which SQL Constraint should be used to restrict invalid account types from being stored in the database?
Ans-- Check*/

Create table Bank_Account_const
(
Accountno int primary key,
customername varchar(50) not null,
Accounttype varchar(30),
check (Accounttype in ('savings', 'current'))
);

-- Insert records

insert into Bank_Account_const (Accountno, customername, Accounttype)
values
(5001, 'John', 'Savings'),
(5002, 'Priya', 'Current');

select * from Bank_Account_const;

-- check the constraint
insert into Bank_Account_const (Accountno, customername, Accounttype)
values
(5003, 'Divya', 'Personal');

SELECT * FROM Bank_Account_const;

/* Scenario 5: Company Asset Management
Whenever a new asset is added to the system,
if the user does not specify the Status,
it should automatically be stored as 'Active'.
Which SQL Constraint can automatically assign a value when no value is provided during insertion?
Ans- Default*/

-- Create Table

create table Asset_Const
(
Assetid int,
Assetname varchar(30),
status varchar(30) default 'Active',
purchasedate date
);

-- Insert values
insert into Asset_Const (Assetid, Assetname, status, purchasedate)
values
(101, 'Laptop', 'Active', '2026-01-15'),
(102, 'Monitor', 'Active', '2026-02-17');

select * from Asset_Const;

-- check constraint- empty
insert into Asset_Const (Assetid, Assetname,purchasedate)
values
(103, 'Mouse','2026-01-18');

-- check constraint- Inactive
insert into Asset_Const (Assetid, Assetname, status, purchasedate)
values
(104, 'CPU','Inactive', '2026-01-18');


-- check constraint- default
insert into Asset_Const (Assetid, Assetname, status, purchasedate)
values
(104, 'CPU','default', '2026-01-18');

-- check constraint- default without ''
insert into Asset_Const (Assetid, Assetname, status, purchasedate)
values
(105, 'CPU',default, '2026-01-18');


select * from Asset_Const;



