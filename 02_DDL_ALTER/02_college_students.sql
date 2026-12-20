/* Scenario 2
A college wants to maintain student details. Create a Student table and insert the following records. 
Later, the college decides to add an Email column.
Question : Modify the Student table by adding a new column called Email. */

# Create and select the database
create database College_Students;
use College_Students;
select database();

# Create the Students table
create table Students(
StudentID Int,
StudentName varchar(50),
course varchar(30)
);

# Insert the assignment records
insert into Students (StudentID, StudentName, Course)
values
(1, 'Rahul', 'SQL'),
(2, 'Priya', 'Python'),
(3, 'Arun', 'Power_BI'),
(4, 'Sneha', 'Java'),
(5, 'Karthik', 'SQL');

# Display the records
select * from Students;

#Scenario 2: Add Email column
alter table Students
add Email varchar(20);

#Verify the new column
desc Students;

select * from Students;
