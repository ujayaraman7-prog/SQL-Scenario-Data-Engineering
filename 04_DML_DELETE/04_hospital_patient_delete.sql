/*Scenario 4 - Hospital Database
A hospital stores patient details.
Create a Patient table and insert the following records.
Later, Patient ID 2 requests that their record be removed from the system.*/

# Create and select the database
create database Hospital;
use Hospital;
select database();

# Create the Patient table
create table Patient (
PatientID int,
PatientName varchar(50),
Disease varchar(50)
);

# Insert the assignment records
insert into Patient (PatientID, PatientName, Disease)
values
(1, 'Ramesh', 'Fever'),
(2, 'Suresh', 'Cold'),
(3, 'Anitha', 'Diabetes'),
(4, 'Meena', 'Asthma'),
(5, 'Kumar', 'Typhoid');

# Display the records
select * from Patient;

#Scenario 4: Delete Patient ID 2 from the table.

delete from Patient
where PatientID = 2;

Select * from Patient;



