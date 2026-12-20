/* Scenario 8 - Library Management System
A librarian accidentally deletes one book record.
Before committing the transaction, they realize the mistake and want to restore the deleted record.*/


# Create and select the database
create database Library;
use Library;
select database();

# Create table Book
create table book(
BookID int,
BookName varchar(50),
Author varchar(50)
);

# Insert the assignment records
insert into Book(BookID, BookName, Author)
values
(1, 'SQL', 'James'),
(2, 'Python Guide', 'Robert'),
(3, 'Java Programming', 'John'),
(4, 'Power BI', 'David'),
(5, 'Data Science', 'Peter');

# Display the records
select * from book;

#Question Delete Book ID 3 and restore it before committing the transaction.

start transaction;

delete from book
where BookID = 3;

select * from book;

rollback;

select * from book;

SELECT @@autocommit;

SHOW TABLE STATUS
WHERE Name = 'Book';


