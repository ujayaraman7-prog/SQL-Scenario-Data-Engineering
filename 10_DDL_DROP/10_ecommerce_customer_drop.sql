/*Scenario 10 - E-Commerce Database
A junior developer accidentally creates a table called CustomerDetails2026.
The company decides to delete the entire table because it is no longer required.*/

# Create and select the database
create database XYZ;
use xyz;
select database();

# Create table CustomerDetails2026
create table CustomerDetails2026(
CustomerID int,
CustomerName varchar(30),
City varchar(30)
);

# Insert the assignment records
insert into CustomerDetails2026 (CustomerID, CustomerName, City)
values
(1, 'John', 'Chennai'),
(2, 'Mary', 'Bangalore'),
(3, 'David', 'Hyderabad'),
(4, 'Sam', 'Coimbatore'),
(5, 'Priya', 'Madurai');

# Display the records
select * from CustomerDetails2026;

# Question-- Delete the entire table permanently from the database.

drop table CustomerDetails2026;

select * from CustomerDetails2026;

desc CustomerDetails2026;

