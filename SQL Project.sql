--Books Table
CREATE TABLE Books(
Book_ID SERIAL PRIMARY KEY,
Title varchar(100),
Author varchar(100),
Genre varchar(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);

--Drop command
DROP TABLE Books;
DROP TABLE Customers;
DROP TABLE Orders;


--Customers table
CREATE TABLE Customers(
Customer_ID SERIAL PRIMARY KEY,
Name varchar(100),
Email varchar(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(150)
);

--orders table
CREATE TABLE Orders(
Order_ID SERIAL PRIMARY KEY,
Customer_Id INT REFERENCES Customers(Customer_ID),
Book_Id INT REFERENCES Books(Book_ID),
Orders_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

--Select command
SELECT*FROM Books;
SELECT*FROM Customers;
SELECT*FROM Orders;

--books table path
COPY Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
FROM'D:\Orders Data\Books.csv'
CSV HEADER;

--Customers table path
COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM'D:\Orders Data\Customers.csv'
CSV HEADER;

--Orders table path
COPY Orders(Order_ID,Customer_Id,Book_Id,Orders_date,Quantity,Total_amount)
FROM'D:\Orders Data\Orders.csv'
CSV HEADER;

--Basic Queries
--Q1 Retrieve all books of fiction genre
SELECT*FROM Books
WHERE 
Genre='Fiction';

--Q2 Find all Books Published after 1950
SELECT*FROM Books
WHERE
Published_year>1950;

--Q3 List all customers from the canada
SELECT* FROM Customers
WHERE
Country='Canada';

--Q4 Show orders placed in november 2023
SELECT*FROM Orders
WHERE
Orders_date BETWEEN '2023-11-01' AND '2023-11-30';

--Q5 Retrieve the total stock of books available
SELECT SUM(stock )
AS 
total_books 
FROM Books;

--Q6 Find the details of most expensive book
SELECT*FROM Books 
ORDER BY Price 
DESC 
LIMIT(1);

-- Q7 Show all customers who ordered more than 1 quantity of a book
SELECT*FROM Orders
WHERE 
quantity>1;

--Q8 Retrieve all orders where the total amount exceeds $20
SELECT*FROM Orders 
WHERE
total_amount>20;

--Q9 List all genres available in the Books table
SELECT DISTINCT genre
FROM Books;

--Q10 Find the book with the lowest stock
SELECT*FROM books
WHERE
stock<10;

--Q11 Calculate the total revenue generated from all orders
SELECT SUM(total_amount) AS total_revenue
FROM Orders;

--Advanced Queries
--Q1 Retrieve the total number of books sold for each genre
SELECT b.genre ,SUM(o.quantity)AS total_books_sold
FROM Orders o
JOIN Books b ON b.book_id=o.book_id
GROUP BY b.genre;

--Q2 Find the average price of books in the "Fantasy" genre
SELECT AVG(price) AS average_price 
FROM Books
WHERE genre='Fantasy';

--Q3 List customers who have placed at least 2 orders
SELECT o.customer_id,c.name,COUNT (o.order_id) AS ORDER_COUNT
FROM orders o
JOIN  customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(order_id)>=2;

--Q4 Find the most frequently ordered book
SELECT o.Book_id,b.title,COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id,b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

--Q5 Show the top 3 most expensive books of 'Fantasy' Genre
SELECT title,genre,price 
FROM books
WHERE 
Genre='Fiction'
ORDER BY price DESC
LIMIT 3;

--Q6 Retrieve the total quantity of books sold by each author
SELECT b.author ,SUM(o.quantity)AS total_quantity_sold
FROM Orders o
JOIN Books b ON b.book_id=o.book_id
GROUP BY b.author;

--Q7 List the cities where customers who spent over $30 are located
SELECT DISTINCT c.city ,total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount>30;

--Q8 Find the customer who spent the most on orders
SELECT c.customer_id,c.name,SUM(o.total_amount)AS Total_spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.name
ORDER BY Total_spent DESC LIMIT 1;

--Q9 Calculate the stock remaining after fulfilling all orders
SELECT b.book_id,b.title,b.stock,COALESCE(SUM(o.quantity),0) AS order_quantity,
b.stock-COALESCE(SUM(o.quantity),0) AS remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id;