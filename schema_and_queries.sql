--1) RETRIEVE TOTAL BOOKS SOLD IN EACH GENRE
SELECT b.genre,SUM(o.quantity) AS Books_sold
FROM books b 
JOIN orders o
ON o.book_id=b.book_id
GROUP BY b.genre;



SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;


--2) Find the average price of books in the "Fantasy" genre
SELECT AVG(price) AS avg_price
FROM books
WHERE genre='Fantasy';

--3) List customers who have placed at least 2 orders
SELECT o.customer_id,c.name,COUNT(o.order_id)AS order_count
FROM orders o
JOIN customers c 
ON o.customer_id=c.customer_id
GROUP BY o.customer_id,c.name
HAVING COUNT(order_id)>=2;

--4) Find the most frequently ordered book 
SELECT o.book_id,b.title,COUNT(o.order_date) AS order_count 
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id,title
ORDER BY order_count DESC
LIMIT 1;

--5) Show the top 3 most expensive books of 'fantasy' genre
SELECT * FROM books
WHERE genre='Fantasy'
ORDER BY price DESC
LIMIT 3;

--6) Retrieve the total quantity of books sold by each author
SELECT b.author,SUM(o.quantity)AS total_books_sold
FROM orders o
JOIN books b
ON o.book_id=b.book_id
GROUP BY b.author;

--7) List the cities where customers who spent over $30 are located
SELECT DISTINCT c.city,to
FROM orders o
JOIN customers c
ON o.customer_id=c.customer_id
WHERE total_amount>30;

--8) Find the customer who spent the most on orders
SELECT c.customer_id,c.name,SUM(o.total_amount)AS total_spent
FROM orders o
JOIN customers c
ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.name
ORDER BY total_spent DESC
LIMIT 1;

--9) Calculate the remaining stock after fulfilling all orders
SELECT b.book_id,b.title,b.stock,COALESCE(SUM(o.quantity),0)AS order_quantity,
       b.stock-COALESCE(SUM(o.quantity),0)AS remaining_stock
FROM books b
LEFT JOIN orders o
ON o.book_id=b.book_id
GROUP BY b.book_id
ORDER BY b.book_id;
