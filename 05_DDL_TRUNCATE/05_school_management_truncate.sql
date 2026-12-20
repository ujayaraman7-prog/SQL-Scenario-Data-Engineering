/* Scenario 5 - School Management System
A school created a temporary table for annual event registration.
After the event, the school wants to remove all records but keep the table for next year.*/

# Create and select the database
create database annual_event_registration;
use annual_event_registration;
select database();

# Create table Records
create table Records(
StudentId int,
StudentName varchar(50),
EventName varchar(50)
);

# Insert the assignment records
insert into Records (StudentID, StudentName, EventName)
values
(1, 'Rahul', 'Dance'),
(2, 'Priya', 'Singing'),
(3, 'Arun', 'Drawing'),
(4, 'Sneha', 'Quiz'),
(5, 'Karthik', 'Drama');

# Display the records
select * from Records;

#Question--Remove all records from the table without deleting the table structure.

truncate table Records;

select * from Records;
