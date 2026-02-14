CREATE DATABASE PROJECT;
USE PROJECT;

# CREATE A Customers TABLE 
CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

# QUERY 1 Insert at least 5 Sample Customers

INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
(1, 'kripal', 'kripal@gmail.com', 'New York'),
(2, 'Raj', 'Raj@gmail.com', 'London'),
(3, 'Manoj', 'Manoj@gmail.com', 'Canada'),
(4, 'Sandip', 'Sandip@gmail.com', 'Australia'),
(5, 'Meet', 'Meet@gmail.com', 'India');

# QUERY 2 Retrieve All Customer Details

SELECT * FROM Customers;

# QUERY 3 Update a Customer's Address

UPDATE Customers
SET Address = 'Dubai'
WHERE CustomerID = 3;

# QUERY 4 Delete a Customer Using CustomerID

DELETE FROM Customers
WHERE CustomerID = 4;

# QUERY 5 Display All Customers Whose Name is 'Alice'

SELECT * FROM Customers
WHERE Name = 'kripal';

SELECT * FROM Customers;


# CREATE ORDER TABLE

CREATE TABLE Orders(
	OrderID INT PRIMARY KEY,
	CustomerID INT,
    OrderDate Date,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

# QUERY 1 Insert at Least 5 Sample Orders

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES 
(101, 1, '2024-01-10', 5000.50),
(102, 2, '2024-02-15', 2500.00),
(103, 1, '2024-03-20', 7000.75),
(104, 3, '2024-02-01', 1500.00),
(105, 2, '2024-01-25', 3200.30);

# QUERY 2 Retrieve All Orders Made by a Specific Customer

SELECT * FROM Orders
WHERE CustomerID = 1;

# QUERY 3 Update an Order's Total Amount

UPDATE Orders
SET TotalAmount = 8000.00
WHERE OrderID = 103;

# QUERY 4 Delete an Order Using OrderID

DELETE FROM Orders
WHERE OrderID = 104;

# QUERY 5 Retrieve Orders Placed in Last 30 Days

SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

# QUERY 6 Retrieve Highest, Lowest, and Average Order Amount

SELECT
	MAX(TotalAmount) AS Highest_Amount,
    MIN(TotalAmount) AS Lowest_Amount,
    AVG(TotalAmount) AS Average_Amount
FROM Orders;

SELECT * FROM Orders;

# Create Products Table

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

# QUERY 1 Insert at Least 5 Sample Products

INSERT INTO Products (ProductID, ProductName, Price, Stock) VALUES
(1, 'Laptop', 55000, 10),
(2, 'Mobile Phone', 15000, 20),
(3, 'Headphones', 1200, 50),
(4, 'Keyboard', 800, 0),
(5, 'Mouse', 600, 15);

# QUERY 2 Retrieve All Products Sorted by Price (Descending)

SELECT * FROM Products
ORDER BY Price DESC;

# QUERY 3 Update Price of a Specific Product

UPDATE Products
SET Price = 1400
WHERE ProductID = 3;

# QUERY 4 Delete a Product If It’s Out of Stock

DELETE FROM Products WHERE Stock = 0;

# QUERY 5 Retrieve Products with Price Between ₹500 and ₹2000

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

# QUERY 6 Retrieve Most Expensive and Cheapest Product (MAX & MIN)

SELECT 
	MAX(Price) AS Most_Expensive_Price,
    MIN(Price) AS Most_Expensive_Price
FROM Products;
    
SELECT * FROM Products;

# Create OrderDetails Table

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

# QUERY 1 Insert at Least 5 Sample Records

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 101, 1, 1, 55000),
(2, 101, 3, 2, 2400),
(3, 102, 2, 1, 15000),
(4, 103, 1, 1, 55000),
(5, 103, 5, 3, 1800);

# QUERY 2 Retrieve All Order Details for a Specific Order

SELECT * FROM OrderDetails
WHERE OrderID = 101;

# QUERY 3 Calculate Total Revenue Using SUM()

SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;


# QUERY 4 Retrieve Top 3 Most Ordered Products

SELECT ProductID, SUM(Quantity) AS Total_Quantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Quantity DESC
LIMIT 3;

# QUERY 5 Count How Many Times a Specific Product Sold

SELECT ProductID, COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 1;

# QUERY 6 ALL IN ONE

SELECT p.ProductName, SUM(o.Quantity) AS Total_Quantity
FROM OrderDetails o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;

SELECT * FROM OrderDetails;