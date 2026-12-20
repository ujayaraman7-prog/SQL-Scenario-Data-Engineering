/* Scenario 3 - Online Shopping System
An online shopping company stores product information.
Create a Product table and insert the following records.
Later, the manager wants to increase the price of Product ID 103.*/

# Create and select the database

create database online_Shopping;
use online_Shopping;
select database();

# Create the Product table
create table Products(
ProductID int,
ProductName varchar(50),
Price int
);

# Insert the assignment records
insert into Products (ProductID, ProductName, Price)
values
(101, 'Laptop', 60000),
(102, 'Mouse', 800),
(103, 'Keyboard', 1200),
(104, 'Monitor', 15000),
(105, 'Printer', 9000);

truncate table Products;

# Display the records
select * from Products;

# Insert the assignment records
insert into Products (ProductID, ProductName, Price)
values
(101, 'Laptop', 60000),
(102, 'Mouse', 800),
(103, 'Keyboard', 1200),
(104, 'Monitor', 15000),
(105, 'Printer', 9000);

select * from Products;

# Update the price of Product ID 103 to 1500.
update Products
set Price = 1500
where ProductID = 103;

select * from Products;

SELECT @@autocommit;
