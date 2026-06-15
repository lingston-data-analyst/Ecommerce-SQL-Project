-- Create a Database
CREATE DATABASE EcommerceDB;

-- Use Databasse
USE EcommerceDB;

-- Create customer table
CREATE TABLE Customers(
	customer_id INT PRIMARY KEY,
	customer_name VARCHAR(100),
	city VARCHAR(100)
    );
    
-- Create product table
CREATE TABLE Products(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
    );
    
-- Create order table
CREATE TABLE Orders(
	order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id)
    );
    
-- Create ordered items table
CREATE TABLE Order_Items(
	order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY(order_id) REFERENCES Orders(order_id),
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
    );
    
-- Insert values into customers table
INSERT INTO Customers VALUES
	(1,'Arun','Chennai'),
    (2,'Priya','Bangalore'),
    (3,'Rahul','Mumbai');
    
-- Insert values into products table
 INSERT INTO Products VALUES
	(101,'Laptop',50000),
    (102,'Mobile',20000),
    (103,'Headphones',2000);
    
-- Insert values into orders table
INSERT INTO Orders VALUES
	(1001,1,'2024-01-10'),
    (1002,2,'2024-01-15'),
    (1003,1,'2024-02-05');
    
-- Insert values into ordered items table
INSERT INTO Order_Items VALUES
	(1,1001,101,1),
    (2,1001,103,2),
    (3,1002,102,1),
    (4,1003,101,1);
 
-- =========================
-- CHECK DATA
-- =========================
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;


-- =========================
-- TOTAL REVENUE
-- =========================
SELECT SUM(p.price * oi.quantity) as TOTAL_REVENUE
FROM Order_Items oi
JOIN Products p
	ON oi.product_id = p.product_id;
  
  
-- =========================
-- TOP SELLING
-- =========================
SELECT p.product_name,
       SUM(oi.quantity) AS total_quantity
FROM Order_Items oi
JOIN Products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC;


-- =========================
-- TOTAL REVENUE BY PRODUCT
-- =========================
SELECT p.product_name,
       SUM(p.price * oi.quantity) AS revenue
FROM Order_Items oi
JOIN Products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;


-- =========================
-- NUMBER OF ORDERS PER CUSTOMER
-- =========================
SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC;


-- =========================
-- CUSTOMER SPENDING
-- =========================
SELECT c.customer_name,
       SUM(p.price * oi.quantity) AS total_spent
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_Items oi
    ON o.order_id = oi.order_id
JOIN Products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;


-- =========================
-- MOST EXPENSIVE PRODUCT
-- =========================
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 1;


-- =========================
-- AVERAGE PRODUCT PRICE
-- =========================
SELECT AVG(price) AS average_price
FROM Products;


-- =========================
-- TOTAL PRODUCTS SOLD
-- =========================
SELECT SUM(quantity) AS total_products_sold
FROM Order_Items;


-- =========================
-- ORDERS WITH CUSTOMER NAMES
-- =========================
SELECT o.order_id,
       c.customer_name,
       o.order_date
FROM Orders o
JOIN Customers c
    ON o.customer_id = c.customer_id;
    

-- =========================
-- COMPLETE SALES REPORT
-- =========================
SELECT c.customer_name,
       p.product_name,
       oi.quantity,
       p.price,
       (p.price * oi.quantity) AS amount
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_Items oi
    ON o.order_id = oi.order_id
JOIN Products p
    ON oi.product_id = p.product_id;