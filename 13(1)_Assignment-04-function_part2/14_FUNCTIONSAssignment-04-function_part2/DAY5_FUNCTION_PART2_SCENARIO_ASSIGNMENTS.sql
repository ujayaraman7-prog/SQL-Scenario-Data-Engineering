/* SQL Multiple Row Functions (Aggregate Functions)  
Scenario Based Task Questions
Scenario 1 – Employee Salary Summary
A company's HR department wants to know the total salary expense paid to all employees every month.
Write a SQL query to generate the required report.*/

-- Create database and table

create database Function_Part2_Assignment;

use Function_Part2_Assignment;

CREATE TABLE Employee
(
    Emp_ID INT,
    Emp_Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Insert values

INSERT INTO Employee
VALUES
(101, 'John', 'Sales', 35000),
(102, 'Alice', 'HR', 42000),
(103, 'David', 'Finance', 50000),
(104, 'Ravi', 'IT', 60000),
(105, 'Meena', 'Sales', 38000),
(106, 'Priya', 'HR', 45000),
(107, 'Kumar', 'IT', 55000),
(108, 'Anitha', 'Finance', 48000);

SELECT * FROM Employee;

select
sum(Salary) as Total_Salary
from Employee;

/* Scenario 2 – Student Average Marks Report
A training institute wants to calculate the average marks scored by all students in the SQL course.
Write a SQL query to display the average marks.*/

-- Create the table

CREATE TABLE Student
(
    Student_ID INT,
    Student_Name VARCHAR(100),
    Course VARCHAR(50),
    Marks INT
);

-- Insert Values

INSERT INTO Student
VALUES
(201, 'Arun', 'SQL', 85),
(202, 'Priya', 'SQL', 90),
(203, 'Karthik', 'Python', 75),
(204, 'Divya', 'SQL', 80),
(205, 'Rahul', 'Python', 70),
(206, 'Meena', 'SQL', 95),
(207, 'Vijay', 'SQL', 65),
(208, 'Anitha', 'Python', 88),
(209, 'Suresh', 'SQL', 75),
(210, 'Kavya', 'SQL', 90);

SELECT * FROM Student;

-- Where and Groupby
select
Course,
avg(Marks) as Avg_Mark
from Student
where course = 'SQL'
group by Course;

/* Scenario 3 – Product Price Analysis
An e-commerce company wants to identify the most expensive product and the least expensive
product available in its inventory.
Write a SQL query to generate the report.*/

-- Create the table

CREATE TABLE Product
(
    Product_ID INT,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- Insert Values

INSERT INTO Product
VALUES
(301, 'Laptop', 'Electronics', 65000),
(302, 'Mouse', 'Electronics', 800),
(303, 'Keyboard', 'Electronics', 1500),
(304, 'Monitor', 'Electronics', 12000),
(305, 'Office Chair', 'Furniture', 8500),
(306, 'Desk', 'Furniture', 15000),
(307, 'Headphones', 'Electronics', 2500),
(308, 'Webcam', 'Electronics', 3000);

Select * from Product;

--- Max and Min price only
select 
max(Price) as Max_Price,
min(Price) as Min_Price
from Product;

-- Max and Min price along with product name

(
select
Product_Name,
Price,
'Maximum_Price' as Price_Type
from Product
order by Price desc
limit 1
)
union all
(
select
Product_Name,
Price,
'Minimum_Price' as Price_Type
from Product
order by Price asc
limit 1
);

/* Scenario 4 – Customer Registration Report
A banking application needs to know how many customers have registered in the system.
Write a SQL query to display the total number of customer records.*/

-- Create the table
CREATE TABLE Customer
(
    Customer_ID INT,
    Customer_Name VARCHAR(100),
    Mobile_No VARCHAR(15),
    City VARCHAR(50)
);

-- Insert values

INSERT INTO Customer
VALUES
(401, 'Arun', '9876543210', 'Chennai'),
(402, 'Priya', '9876543211', 'Bangalore'),
(403, 'Karthik', '9876543212', 'Chennai'),
(404, 'Divya', '9876543213', 'Mumbai'),
(405, 'Rahul', '9876543214', 'Delhi'),
(406, 'Meena', '9876543215', 'Chennai'),
(407, 'Vijay', '9876543216', 'Hyderabad'),
(408, 'Anitha', '9876543217', 'Bangalore'),
(409, 'Suresh', '9876543218', 'Mumbai'),
(410, 'Kavya', '9876543219', 'Chennai'),
(411, 'Ramesh', NULL, 'Delhi'),
(412, 'Lakshmi', NULL, 'Hyderabad');

SELECT * FROM Customer;

select
count(*) as Total_Customer
from Customer;

/* Scenario 5 – Company Salary Dashboard
The management team wants a salary summary dashboard that displays the following information:
Total number of employees
• Total salary paid
• Average salary
• Highest salary
• Lowest salary
Write a single SQL query to generate the dashboard.*/

-- Display employee table

select * from Employee;

-- insert 2 more records

INSERT INTO Employee
VALUES
(109, 'Sanjay', 'Marketing', 52000),
(110, 'Lakshmi', 'Finance', 47000);


select * from Employee;

select
count(*) as Total_Employee,
sum(Salary) as Total_Salary,
avg(Salary) as Avg_Salary,
max(Salary) as Max_Salary,
min(Salary) as Min_Salary
from Employee; 





 
