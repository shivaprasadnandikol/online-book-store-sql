create database BOOK;
USE BOOK;

SELECT * FROM BOOKS;
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;

create table Miraj (
Book_ID SERIAL primary key,
Title varchar(50),
Author varchar(50),
Genre varchar(50),
Published_year int,
Price float,
stock int
);

CREATE TABLE SAPNA (
Customer_ID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(50),
Phone INT,
City VARCHAR(50),
Country VARCHAR(50)
);

CREATE TABLE ORD (
Order_ID INT PRIMARY KEY,
Customer_ID	INT REFERENCES SAPNA(CUSTOMER_ID),
Book_ID	INT REFERENCES MIRAJ(BOOK_ID),
Order_Date DATE,
Quantity INT,
Total_Amount FLOAT
);

select * from Miraj;
select * from SAPNA;
select * from ORD;

-- Retrive all books in the "Fiction" genre --
select * from miraj where Genre='Fiction';

-- Find books published after the year 1950 --
select * from miraj where published_year>=1950;

-- List all customers from the Canada--
select * from SAPNA where country='canada';

-- Show orders placed in November 2023 --
select * from ORD where Order_Date BETWEEN '2023-11-01' And '2023-11-30';

-- Retrieve the total stock of books available --
select sum(stock) from miraj;

-- Find the details of the most expensive book--
select *  from miraj order by price desc limit 1;

-- Retrieve all orders where the total amount exceeds 20 --
select * from ORD Where Total_Amount>20;

-- Show all customers who ordered more than 1 quantity of a book--
select * from ORD WHERE Quantity>1;

-- List all genres available in the Books table --
select Genre from miraj;

-- Find the book with the lowest stock -- 
select min(stock) from miraj;

-- Calculate the total revenue generated from all orders -- 
select sum(Total_Amount) from ORD;


--- Advanced questions ---
-- Retrieve the total number of books sold for each genre --
select m.Genre, sum(o.Quantity) AS Total_Books_sold
From ord O
INNER JOIN Miraj m on o.book_id = m.book_id
group by m.genre;

---  Find the average price of books in the "Fantasy" genre --
select avg(Price) as Avg_price
from miraj
where genre='fantasy';

-- List customers who have placed at least 2 orders --
select Customer_ID ,count(Order_id) AS Order_count
from  ord
group by Customer_ID
having count(Order_id) >=2;

--- Find the most frequently ordered book -- 
select book_id, count(order_id) as Order_count
from ord
group by book_id
order by Order_count desc limit 1;

--- using the book name  using joins -- 
select o.book_id, m.title, count(order_id) as Order_count
from ord o
INNER JOIN miraj m ON o.book_id=m.book_id
group by o.book_id, m.book_id
order by Order_count desc limit 1;

-- Show the top 3 most expensive books of 'Fantasy' Genre--
select * from miraj
where genre='Fantasy'
order by price desc limit 3;

-- Retrieve the total quantity of books sold by each author -- 
select m.author, sum(o.Quantity) AS Total_sold_qty
from ord o
inner join miraj m on o.book_id=m.book_id
group by m.author;

--- List the cities where customers who spent over 30 are located --- (distinct=unique)--
select distinct s.city, total_amount	
from ord o
inner join sapna s on o.customer_id=s.customer_id
where o.Total_Amount > 30;

-- Find the customer who spent the most on orders--
select s.customer_id, s.name, sum(o.Total_Amount) AS Total_Spent
from ord o
inner join sapna s on o.customer_id=s.customer_id
group by s.customer_id, s.name
order by Total_Spent desc limit 1;

-- Calculate the stock remaining after fulfilling all orders -- 
select m.book_id, m.title, m.stock, coalesce(sum(o.Quantity),0) AS Order_qty,
m.stock -  coalesce(sum(o.Quantity),0) AS Remaining_qty
from miraj m
LEFT JOIN ord o on m.book_id=o.book_id
GROUP BY m.book_id order by m.book_id;

