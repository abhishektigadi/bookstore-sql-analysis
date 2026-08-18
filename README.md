# 📚 Online Bookstore SQL & Data Analysis

## 📌 Project Overview
This project models and analyzes a relational database for an **Online Bookstore** using **PostgreSQL**. It covers database schema design (with primary and foreign key constraints), bulk CSV data ingestion, basic data retrieval queries, and advanced analytical insights focused on sales, revenue, customer behavior, and inventory management.

---

## 📊 Database Schema & ERD Model

The database contains 3 core tables with relational integrity constraints:

* **`books`**: Stores catalog metadata including genres, pricing, publication years, and current inventory levels.
* **`customers`**: Contains customer demographics and geographic details.
* **`orders`**: Tracks individual purchase transactions linking customers to books.

### Schema Definition
```sql
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS books;

CREATE TABLE books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(50),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10,2),
    Stock INT
);

CREATE TABLE customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Phone INT,
    City VARCHAR(50),
    Country VARCHAR(100)
);

CREATE TABLE orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES customers(Customer_ID),
    Book_ID INT REFERENCES books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);

COPY books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM '/path/to/Books.csv'
CSV HEADER;

COPY customers(Customer_ID, Name, Email, Phone, City, Country)
FROM '/path/to/Customers.csv'
CSV HEADER;

COPY orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM '/path/to/Orders.csv'
CSV HEADER;
