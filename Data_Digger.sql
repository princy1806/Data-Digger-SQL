-- CREATE DATABASE
CREATE DATABASE Data_digger;
USE Data_digger;

-- 1. CUSTOMERS TABLE

CREATE TABLE Customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR (30) NOT NULL,
    customer_email VARCHAR (100) UNIQUE,-- no duplicate emails are allowed
    customer_address VARCHAR (200) NOT NULL  
);

INSERT INTO Customers(customer_id, customer_name, customer_email,customer_address)
VALUES(1, "Rahul shah","rahulshah147@gmail.com", "Rajkot"),
(2, "Rushi raiyani", "rushiraiyani123@gmail.com", "Jamnagar"),
(3, "Alice trivedi","alicetrivedi32@gmail.com", "Delhi"),
(6, "David patel" , "davidpatel244@gmail.com", "Surat"),
(5, "Bhagy shah", "bhagyshah45@gmail.com", "Ahemedabad");

-- Retrieve all customer details
SELECT * FROM Customers;

-- Update a customer's address
UPDATE Customers SET customer_address = "Gandhinagar" WHERE customer_id = 2;

-- Delete a customer using id
DELETE FROM Customers WHERE customer_id = 6;

-- Display all customer whose name is alice
SELECT *
FROM Customers
WHERE customer_name = 'Alice trivedi';

-- 2. ORDERS TABLE

CREATE TABLE Orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),   
    FOREIGN KEY (customer_id) 
    REFERENCES Customers(customer_id)
);

INSERT INTO Orders(order_id, customer_id, order_date, total_amount)
VALUES(101, 1, '2026-11-20',2200),
(102, 2, '2026-11-21', 3000),
(103, 3, '2026-11-22', 4100),
(104, 5, '2026-11-15', 500),
(105, 2, '2026-11-28',8000);

-- Retrieve all customer made by specific customer 
SELECT * FROM Orders WHERE customer_id = 3;

-- Update an order's total amount
UPDATE Orders SET total_amount = 5000 WHERE order_id = 104;

-- Delete an order using its order id
DELETE FROM Orders WHERE order_id = 101;

-- Retrive order place in the last 30 days
SELECT *FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
--INTERVAL in SQL means a specific period of time

-- Retrive the highest, lowest and average order amount using aggeregate function 
SELECT MAX(total_amount) AS Highest_order FROM Orders;
SELECT MIN(total_amount) AS Lowest_order FROM Orders;
SELECT AVG(total_amount) AS Average_order FROM Orders;

-- 3. PRODUCTS TABLE

CREATE TABLE Products(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(30) NOT NULL,
    product_price DECIMAL (10,2),
    product_stock INT 
);

INSERT INTO Products(product_id, product_name, product_price, product_stock)
VALUES(1, "Mouse", 500, 10),
(2, "Keyboard", 1200, 5),
(3, "Moniter", 8000, 3),
(4, "USB", 300, 0),
(5, "Headphones", 2000, 8);

-- Retrieve all products sorted by price in descending order 
SELECT * FROM Products 
ORDER BY product_price DESC;

-- Update the price of specific order
UPDATE Products SET product_price = 10000 WHERE product_id = 1;

-- Delete product if it out of stock
DELETE FROM Products WHERE product_stock = 0;

-- Retrieve products whose price is between Rs.500 and Rs.2000
SELECT * FROM Products WHERE product_price BETWEEN 500 AND 2000;

-- Retrieve the Most expensive and Cheapest product using MAX() and MIN()
SELECT MAX(product_price) AS Most_Expensive_Product FROM Products;
SELECT MIN(product_price) AS Cheapest_Product FROM Products;

-- 4. ORDERDETAIL TABLE

CREATE TABLE OrderDetails(
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    order_quantity INT,
    subtotal DECIMAL (10,2),
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id) 
    REFERENCES Products(product_id)
);

INSERT INTO OrderDetails
(order_detail_id, order_id, product_id, order_quantity, subtotal)
VALUES
(1, 102, 1, 2, 1000),
(2, 102, 2, 1, 1200),
(3, 103, 3, 3, 2000),
(4, 104, 3, 1, 8000),
(5, 105, 5, 1, 500);

-- Retrieve all order details for specific order 
SELECT * FROM OrderDetails;

-- Calculate the total revenue generated from all order using SUM()
SELECT SUM(subtotal) AS Total_Revenue
FROM OrderDetails;

-- Retrieve the top 3 most ordered products
SELECT product_id, SUM(order_quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY product_id
ORDER BY TotalQuantity DESC
LIMIT 3;

-- Count how many times a specific product has been sold
SELECT COUNT(*) -- COUNT(*) = Counts the number of rows
FROM OrderDetails
WHERE product_id = 1;

