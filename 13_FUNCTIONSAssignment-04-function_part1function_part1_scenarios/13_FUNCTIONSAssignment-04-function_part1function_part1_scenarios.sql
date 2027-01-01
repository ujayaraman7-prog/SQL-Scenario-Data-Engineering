/* SQL Single Row Functions – Scenario Based Task Questions
Scenario 1 – Employee Name Standardization
A company stores employee names in different formats such as lowercase, uppercase, and mixed case.
The HR department wants a report where all employee names are displayed in uppercase.
Write a SQL query to generate the required report.*/

-- Create Database
create database if not exists Function_Part1_Scenarios;

use Function_Part1_Scenarios;

-- Verify database
SELECT DATABASE();

-- Create table Employee_Name_Standardization

create table Employee_Name_Standardization
(
Emp_ID int,
Emp_Name varchar(100),
Department varchar(50),
salary decimal(10,2)
);

DESC Employee_Name_Standardization; 

-- Insert values

INSERT INTO Employee_Name_Standardization
(Emp_ID, Emp_Name, Department, Salary)
VALUES
(101, 'john smith', 'Sales', 35000.00),
(102, 'ALICE JOHNSON', 'HR', 45000.00),
(103, 'David Miller', 'Finance', 55000.00),
(104, 'ravi kumar', 'IT', 40000.00),
(105, 'PRIYA SHARMA', 'Marketing', 60000.00),
(106, 'kArThIk rAj', 'Operations', 50000.00);

SELECT *
FROM Employee_Name_Standardization;

select
Emp_ID,
upper(Emp_Name) As Formatted_Names,
Department,
salary
FROM Employee_Name_Standardization;

/* Scenario 2 – Product Price Calculation
An online shopping company stores product prices with decimal values.
The finance team wants to generate a report showing:
• Original Price
• Rounded Price
• Ceiling Price
• Floor Price*/

-- Create a Product table

CREATE TABLE Product
(
    Product_ID INT,
    Product_Name VARCHAR(100),
    Price DECIMAL(10,2),
    Category VARCHAR(50)
);

-- Insert vales

INSERT INTO Product
(Product_ID, Product_Name, Price, Category)
VALUES
(201, 'Laptop', 59999.75, 'Electronics'),
(202, 'Mouse', 499.40, 'Accessories'),
(203, 'Keyboard', 850.60, 'Accessories'),
(204, 'Monitor', 12999.20, 'Electronics'),
(205, 'Printer', 7499.85, 'Electronics'),
(206, 'USB Cable', 199.30, 'Accessories'),
(207, 'Headphones', 1499.50, 'Audio'),
(208, 'Webcam', 2499.99, 'Accessories');

SELECT *
FROM Product;

select
Product_ID,
Product_Name,
Category,
Price as Original_Price,
round(Price) as Rounded_Price,
ceil(Price) as Ceiling_Price,
floor(Price) as Floor_Price
from Product;

/* Scenario 3 – Employee Joining Date Report
The HR department wants to analyze employee joining details.
Generate a report displaying:
• Employee Name
• Joining Date
• Joining Year
• Joining Month
• Joining Day*/

-- Create the table

CREATE TABLE Employee_Joining_Date
(
    Emp_ID INT,
    Emp_Name VARCHAR(100),
    Join_Date DATE,
    Department VARCHAR(50)
);

DESC Employee_Joining_Date;

-- Insert values

INSERT INTO Employee_Joining_Date
(Emp_ID, Emp_Name, Join_Date, Department)
VALUES
(301, 'Arun Kumar', '2020-01-15', 'Finance'),
(302, 'Priya Sharma', '2021-06-23', 'HR'),
(303, 'Karthik Raj', '2022-11-23', 'IT'),
(304, 'Divya Menon', '2023-03-08', 'Marketing'),
(305, 'Rahul Verma', '2024-09-17', 'Sales'),
(306, 'Sneha Reddy', '2025-12-05', 'Operations'),
(307, 'Vijay Kumar', '2026-07-21', 'Finance');

SELECT *
FROM Employee_Joining_Date;

select
Emp_Name,
Join_Date as Joining_Date,
year(Join_Date) as Joining_Year,
month(Join_Date) as Joining_Month,
day(Join_Date) as Joining_Day
from
Employee_Joining_Date;

/* Scenario 4 – Customer Information Cleanup
A customer database contains NULL values in mobile numbers and email addresses.
The customer support team wants a report where NULL values are replaced
with appropriate display values without modifying the original data.*/

-- Create the Customer table
CREATE TABLE Customer
(
    Customer_ID INT,
    Customer_Name VARCHAR(100),
    Mobile_No VARCHAR(15),
    Email VARCHAR(100)
); 

desc Customer;

-- Insert Values

INSERT INTO Customer
(Customer_ID, Customer_Name, Mobile_No, Email)
VALUES
(401, 'Arun Kumar', '9876543210', 'arun@gmail.com'),
(402, 'Priya Sharma', NULL, 'priya@gmail.com'),
(403, 'Karthik Raj', '9876501234', NULL),
(404, 'Divya Menon', NULL, NULL),
(405, 'Rahul Verma', '9876512345', 'rahul@gmail.com'),
(406, 'Sneha Reddy', NULL, 'sneha@gmail.com'),
(407, 'Vijay Kumar', '9876523456', NULL),
(408, 'Meena Krishnan', '9876534567', 'meena@gmail.com');

SELECT *
FROM Customer;

select
Customer_ID,
Customer_Name,
ifnull(Mobile_No, 'Not Available') as Mobile_No_Cleanup,
ifnull(Email,'Not Available') as Email_Cleanup
from Customer;

/* using COALESCE
Suppose a customer has three possible contact numbers:
1. Primary mobile number
2. Alternative mobile number
3. Business contact number
The support team wants the first available number.*/

-- – Add two columns to the Customer table
alter table customer
add Alternative_no varchar(15),
add Business_no varchar(15);

-- Add values

UPDATE Customer
SET
    Alternative_No = CASE Customer_ID
        WHEN 401 THEN NULL
        WHEN 402 THEN '9876543201'
        WHEN 403 THEN NULL
        WHEN 404 THEN '9876543202'
        WHEN 405 THEN NULL
        WHEN 406 THEN NULL
        WHEN 407 THEN '9876543203'
        WHEN 408 THEN NULL
    END,
    Business_No = CASE Customer_ID
        WHEN 401 THEN '9876543299'
        WHEN 402 THEN '9876543298'
        WHEN 403 THEN '9876543297'
        WHEN 404 THEN '9876543296'
        WHEN 405 THEN '9876543295'
        WHEN 406 THEN '9876543294'
        WHEN 407 THEN '9876543293'
        WHEN 408 THEN '9876543292'
    END
WHERE Customer_ID BETWEEN 401 AND 408;

SELECT *
FROM Customer;

/* Scenario 4
Imagine customer support wants to contact customers.
They want one column called Available_Contact that selects the first available number.
The priority is:
1. Mobile_No
2. Alternative_No
3. Business_No*/

select
Customer_ID,
Customer_Name,
coalesce
(Mobile_No,
Alternative_no,
Business_no,
'Not_Available'
) as Available_Contact
from Customer;

/* Scenario 5 – Student Performance Report
A training institute wants to categorize students based on their marks.
Generate a report that displays:
• Student Name
• Marks
• Performance Status based on a condition
The report should classify students according to the business rule
Marks	Performance Status
75–100	Distinction
60–74	First Class
50–59	Second Class
40–49	Pass
Below 40	Fail*/

-- Create student table

CREATE TABLE Student
(
    Student_ID INT,
    Student_Name VARCHAR(100),
    Marks INT,
    Course VARCHAR(50)
);

desc student;

-- Insert record

INSERT INTO Student
(Student_ID, Student_Name, Marks, Course)
VALUES
(501, 'Arun Kumar', 85, 'Data Engineering'),
(502, 'Priya Sharma', 75, 'Python'),
(503, 'Karthik Raj', 74, 'SQL'),
(504, 'Divya Menon', 60, 'Data Analytics'),
(505, 'Rahul Verma', 59, 'Python'),
(506, 'Sneha Reddy', 50, 'SQL'),
(507, 'Vijay Kumar', 49, 'Data Engineering'),
(508, 'Meena Krishnan', 40, 'Data Analytics'),
(509, 'Ajay Kumar', 39, 'Python'),
(510, 'Nisha Patel', 95, 'SQL');

SELECT *
FROM Student;


-- Using IF()
select
Student_ID,
Student_Name,
Marks,
Course,
if(Marks >= 75, 'Distinction',
if(Marks >= 60, 'First_Class',
if(Marks >= 50, 'Second Class',
if(Marks >= 40, 'Pass', 
'fail'
)
)
)
) as Performance_Status
from Student;

-- Using CASE
Select
Student_ID,
Student_Name,
Marks,
Course,
case
when Marks >= 75 then 'Distinction'
when Marks >= 60 then 'First Class'
when Marks >= 50 then 'Second Class'
when Marks >= 40 then 'Pass'
else 'Fail'
end as Performance_Status
from Student;





