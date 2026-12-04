create database onlinebookstore;
use onlinebookstore;
show tables;

-- 1)Retrive all books in fiction genre 
select * from books where genre="fiction";

-- 2) Find books published after the year 1950
select * from books where published_year>1950;

-- 3) List all customers from the Canada
select * from customers where country ="Canada";

-- 4) Show orders placed in November 2023
select * from orders where order_date between '2023-11-1' and '2023-11-30' order by order_date asc;		

-- 5) Retrieve the total stock of books available
select sum(stock) as total_stock_availabel from books;

-- 6) Find the details of the most expensive book
select * from books where price=(select max(price) from books);

-- 7) Show all customers who ordered more than 1 quantity of a book 
select title,author,customer_id,quantity,price,genre from orders join books on orders.book_id=books.book_id where quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20
select * from orders where total_amount>20;

-- 9) List all genres available in the Books table
select distinct(genre)from books;

-- 10) Find the book with the lowest stock
select * from books where stock = (select min(stock) from books);

-- 11) Calculate the total revenue generated from all orders per genre
select sum(total_amount),genre from orders left join books on orders.book_id=books.book_id group by genre;

-- 12) Retrieve the total number of books sold for each genre
select sum(quantity) as total_sales ,genre from orders left join books on orders.book_id=books.book_id group by genre order by total_sales desc;

-- 13) Find the average price of books in the "Fantasy" genre
select avg(price),genre from books where genre="Fantasy" ;

-- 14) List customers who have placed at least 2 orders 
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 2;

-- 15) Find the most frequently ordered book
SELECT
    b.book_id,
    b.title,
    COUNT(o.order_id) AS total_orders
FROM books AS b
INNER JOIN orders AS o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY total_orders DESC
LIMIT 1;

-- 16)Show the top 3 most expensive books of 'Fantasy' Genre
SELECT
    title,
    price,
    genre
FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;

-- 17) Retrieve the total quantity of books sold by each author
select b.author,
   sum(o.quantity) 
as total_quantity from books as b
 inner join orders as o 
 on b.book_id=o.book_id 
 group by b.author
 order by total_quantity desc;
 
-- 18)List the cities where customers who spent over $30 are located
SELECT DISTINCT city
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING SUM(total_amount) > 30
);

-- 19) Find the customer who spent the most on orders
SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

--   20) Calculate the stock remaining after fulfilling all orders
SELECT
    b.book_id,
    b.title,
    b.stock AS original_stock,
    COALESCE(SUM(o.quantity), 0) AS total_sold,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books AS b
LEFT JOIN orders AS o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock;
select * from books;
