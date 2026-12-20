/*Scenario 7 - Banking System
A bank manager updates a customer's account balance.
The manager wants the changes to be permanently saved in the database.*/

# Create and select the database
create database Banking_System;
use Banking_System;
select database();

# Create table Account
create table Account(
Account_no int,
Customer_Name varchar(50),
Balance int
);

# Insert the assignment records
insert into Account (Account_no, Customer_Name, Balance)
values
(1001, 'John', 50000),
(1002, 'Mary', 30000),
(1003, 'David', 70000),
(1004, 'Sam', 45000),
(1005, 'Priya', 60000);

# Display the records
select * from Account;

# Question-- Update Account No. 1002's balance to 35000 and permanently save the changes.
update Account
set Balance = 35000
where Account_no = 1002;

commit;

select * from Account;

