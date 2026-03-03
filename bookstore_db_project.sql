-- Authors Table 
CREATE TABLE IF NOT EXISTS Authors (
    author_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    nationality VARCHAR(50),
    birth_date DATE
);

-- Books Table 
CREATE TABLE IF NOT EXISTS Books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(600) NOT NULL, -- INCREASED from VARCHAR(255) to VARCHAR(600)
    author_id INT,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    publication_year INT,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    genre VARCHAR(50),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- Customers Table 
CREATE TABLE IF NOT EXISTS Customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(15), 
    registration_date DATE DEFAULT CURRENT_DATE
);

-- Orders Table 
CREATE TABLE IF NOT EXISTS Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Order_Items Table 
CREATE TABLE IF NOT EXISTS Order_Items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT,
    book_id INT,
    quantity INT NOT NULL,
    price_per_unit DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

--data cleaning

--Find duplicate records in the customers table.

select customer_id as duplicate from customers
group by customer_id
having count(*)>1

--Check for any NULLs in books, authors, or orders
select *from books
where book_id is null or price is null or stock_quantity is null

select *from authors
where author_id is null or nationality is null

select *from orders
where order_id is null or total_amount is null

--Identify customers with invalid email or phone formats.
select * from customers
where email not  like '%@%.%';

select * from customers
where phone_number not like '%-%-%'

--. Data Integration --
--Get a list of all orders along with book price and quantities.
select
     o.order_id,
	 o.order_date,
	 o.total_amount ,
	 b.price,
	 oi.quantity
	 from orders as o
join order_items as oi on oi.order_id=o.order_id
join books b on b.book_id=oi.book_id

--Find the total number of books ordered by each customer.
select
     c.customer_id,
     sum(o.order_id) as total_orders
	 from customers c
join orders o on o.customer_id=c.customer_id
group by c.customer_id

--Show each author's books and the total number of times each book was ordered.
select a.author_id,
       b.book_id,
	   sum(oi.quantity) total_orders from authors a
join books b on a.author_id=b.author_id
join order_items oi on  oi.book_id=b.book_id
group by a.author_id,b.book_id

--Find the top-selling author overall?

SELECT 
    a.author_id,
    a.first_name,
    SUM(oi.quantity) AS total_books_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN order_items oi ON b.book_id = oi.book_id
GROUP BY a.author_id, a.first_name
ORDER BY total_books_sold DESC
LIMIT 1;

--Which 5 customers have spent the most overall?
select concat(c.first_name,' ',c.last_name) as customer_name,
       sum(oi.quantity*oi.price_per_unit) as amount_spent
from customers  c 
join orders o  on o.customer_id=c.customer_id
join order_items oi on oi.order_id=o.order_id
group by customer_name
order by amount_spent desc
limit 5;

--What is the total revenue generated each month?

select sum(oi.quantity* oi.price_per_unit) as revenue,
          extract (month from o.order_date) as each_month  from order_items oi
join orders o on o.order_id=oi.order_id
group by each_month
order by each_month

--Find the busiest day/week/month for orders.

select DATE_TRUNC('month', order_date) as busy_month,
   count(order_id) as cnt
   from orders
group by busy_month
order by cnt desc
limit 1;

--Which authors generated the highest revenue

select concat(a.first_name,' ',a.last_name) as authors_name ,
        max(oi.quantity*oi.price_per_unit)  as high_revenue
from authors a
join books b on b.book_id=a.author_id
join order_items oi on oi.book_id=b.book_id
group by authors_name
order by high_revenue desc
limit 1;

--   Best-sellers books
select b.book_id, sum(oi.quantity*oi.price_per_unit) as total_sold
from books b 
join order_items oi on oi.book_id=b.book_id
group by b.book_id
order by total_sold desc;


