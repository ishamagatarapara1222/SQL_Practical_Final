-- ============================================================
-- Smart Library Management System (MySQL)
-- ============================================================

create database if not exists library_db;
use library_db;


-- PART 1: CREATE TABLES  

-- Authors table
create table Authors (
    author_id int primary key auto_increment,
    name varchar(100) not null,
    email varchar(100)
);

-- Books table 
CREATE TABLE Books (
    book_id int primary key auto_increment,
    title varchar(150) not null,
    author_id int,
    category varchar(50),
    isbn varchar(20),
    published_date date,
    price decimal(8,2),
    available_copies int default 0,
    foreign key (author_id) references Authors(author_id)
);

-- Members table
create table Members (
    member_id int primary key auto_increment,
    name varchar(100) not null,
    email varchar(100),
    phone_number varchar(15),
    membership_date date
);


create table Transactions (
    transaction_id int primary key auto_increment,
    member_id int not null,
    book_id int not null,
    borrow_date date not null,
    return_date date,                  
    fine_amount decimal(8,2) default 0,
    foreign key (member_id) references Members(member_id),
    foreign key (book_id) references Books(book_id)
);


-- PART 2: INSERT SAMPLE DATA 

-- Insert authors 
insert into Authors (author_id ,name, email) values
(1,'J.K. Rowling', 'jk@example.com'),
(2,'  Stephen Hawking ', 'hawking@example.com'),
(3,'Chetan Bhagat', 'chetan@example.com'),
(4,'A.P.J. Abdul Kalam', null),
(5,'George Orwell', 'orwell@example.com');

-- Insert books
insert into Books (title, author_id, category, isbn, published_date, price, available_copies) values
('Harry Potter', 1, 'Fantasy', '9780747532699', '1997-06-26', 450.00, 5),
('A Brief History of Time', 2, 'Science', '9780553380163', '1988-04-01', 400.00, 3),
('Five Point Someone', 3, 'Fiction', '9788129104595', '2004-01-01', 250.00, 0),
('Wings of Fire', 4, 'Biography', '9788173711466', '1999-01-01', 300.00, 4),
('1984', 5, 'Fiction', '9780451524935', '1949-06-08', 350.00, 2),
('The Universe in a Nutshell', 2, 'Science', '9780553802023', '2001-11-06', 480.00, 2),
('Half Girlfriend', 3, 'Fiction', '9788129135728', '2014-10-01', 200.00, 6),
('Ignited Minds', 4, 'Science', '9780143030829', '2016-03-15', 550.00, 1),
('Animal Farm', 5, 'Fiction', '9780451526342', '1945-08-17', 220.00, 3),
('The Cursed Child', 1, 'Fantasy', '9781338216660', '2021-07-31', 600.00, 4);

-- Insert members
insert into Members (name, email, phone_number, membership_date) value
('Aarav Shah', 'aarav@example.com', '9876543210', '2019-05-10'),
('Diya Patel', 'diya@example.com', '9876543211', '2021-08-15'),
('Rohan Mehta', null, '9876543212', '2022-03-20'),
('Isha Desai', 'isha@example.com', '9876543213', '2023-01-05'),
('Karan Joshi', 'karan@example.com', '9876543214', '2020-11-25'),
('Neha Trivedi', null, '9876543215', '2024-02-14');

-- Insert transactions

insert into Transactions (member_id, book_id, borrow_date, return_date, fine_amount) values
(1, 1, '2025-12-10', '2025-12-20', 0),
(1, 2, '2026-01-05', '2026-01-30', 55),
(1, 5, '2026-03-01', '2026-03-10', 0),
(2, 1, '2026-02-01', '2026-02-10', 0),
(2, 4, '2026-04-12', '2026-05-12', 80),
(2, 7, '2026-08-01', null, 0),
(3, 1, '2026-01-20', '2026-02-01', 0),
(3, 3, '2026-09-10', null, 0),
(4, 2, '2026-10-05', '2026-10-15', 0),
(4, 1, '2026-11-01', null, 0),
(5, 5, '2025-12-15', '2025-12-25', 0),
(5, 9, '2026-02-20', '2026-03-25', 105);

-- PART 3: CRUD OPERATIONS 

insert into Authors (name, email)
values ('Paulo Coelho', 'paulo@example.com');

insert into Books (title, author_id, category, isbn, published_date, price, available_copies)
values ('The Alchemist', 6, 'Fiction', '9780062315007', '1988-01-01', 320.00, 5);

insert into Members (name, email, phone_number, membership_date)
values ('Meera Kapoor', 'meera@example.com', '9876543216', '2024-06-01');

insert into Transactions (member_id, book_id, borrow_date)
values (1, 4, CURDATE());

update Books 
set available_copies = available_copies - 1 
where book_id = 4;


update Transactions 
set return_date = CURDATE()
where member_id = 1 and book_id = 4 and return_date is null;

update Books set available_copies = available_copies + 1 
where book_id = 4;


select * from Books where available_copies > 0;


-- PART 4: WHERE, HAVING, LIMIT 


select title, published_date from Books
where year(published_date) > 2015;


select title, price from Books
order by price desc
limit 5;


select name, membership_date from Members
where membership_date < '2022-01-01';


select category, COUNT(*) as total_books
from Books
group by category
having COUNT(*) > 2;


-- PART 5: AND, OR, NOT 


select title, category, price 
from Books
where category = 'Science' and price < 500;


select title from Books
where not available_copies > 0;


-- PART 6: ORDER BY, GROUP BY 


select title from Books order by title asc;



select category, COUNT(*) as total_books
from Books
group by category;


-- PART 7: AGGREGATE FUNCTIONS 

select category, COUNT(*) as total_books 
from Books 
group by category;


select avg(price) as average_price 
from Books;


select b.title, COUNT(t.transaction_id) AS times_borrowed
from Books b
join Transactions t on b.book_id = t.book_id
group by b.book_id, b.title
order by times_borrowed desc
limit 1;


select SUM(fine_amount) AS total_fines from Transactions;


select MIN(price) AS cheapest, MAX(price) AS costliest from Books;

-- PART 8: JOINS

-- INNER JOIN
select b.title, a.name as author_name
from Books b
inner join Authors a on b.author_id = a.author_id;

-- LEFT JOIN
select m.name, t.book_id, t.borrow_date
from Members m
left join Transactions t on m.member_id = t.member_id;

-- RIGHT JOIN
select b.title
from Transactions t
right join Books b on t.book_id = b.book_id
where t.transaction_id is null;

-- FULL OUTER JOIN

select m.name as member_name, t.transaction_id
from Members m
left join Transactions t on m.member_id = t.member_id
where t.transaction_id is null

union

select m.name as member_name, t.transaction_id
from Members m
right join Transactions t ON m.member_id = t.member_id
where m.member_id IS null;

-- PART 9: SUBQUERIES 

select title from Books
where book_id in (
    select book_id from Transactions
    where member_id in (
        select member_id from Members
        where membership_date > '2022-12-31'
    )
);


select title from Books
where book_id = (
    select book_id from Transactions
    group by book_id
    order by COUNT(*) desc
    limit 1
);

select name from Members
where member_id not in (select member_id from Transactions);


-- PART 10: DATE & TIME FUNCTIONS

-- Count books by publication year
select year(published_date) as publish_year, COUNT(*) as total_books
from Books
group by year(published_date)
order by publish_year;

select transaction_id, DATE_FORMAT(borrow_date, '%d-%m-%Y') AS borrow_date_formatted
from Transactions;

-- PART 11: STRING FUNCTIONS 


select UPPER(title) as title_upper from Books;

select TRIM(name) as clean_name from Authors;

update Authors set name = TRIM(name);

select name, IFNULL(email, 'Not Provided') as email 
from Members;

select name, IFNULL(email, 'Not Provided') as email 
from Authors;


-- PART 12: CASE EXPRESSIONS 


select m.name,
       case
           when MAX(t.borrow_date) >= DATE_SUB(CURDATE(), interval 6 month)
           then 'Active'
           else 'Inactive'
       end as Membership_Status
from Members m
left join Transactions t on m.member_id = t.member_id
group by m.member_id, m.name;


select title, published_date,
       case
           when year(published_date) > 2020 then 'New Arrival'
           when year(published_date) < 2000 then 'Classic'
           else 'Regular'
       end as book_type
from Books;


-- PART 13: DELETE (run this LAST) 


delete from Members
where member_id not in (
    select member_id from Transactions
    where borrow_date >= DATE_SUB(CURDATE(), interval 1 year)
);

select * from Members;