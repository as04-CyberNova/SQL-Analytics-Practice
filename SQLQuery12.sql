CREATE TABLE SalesOrders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    ProductCategory VARCHAR(50),
    ProductName VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    OrderDate DATE,
    PaymentMode VARCHAR(30),
    SalesRep VARCHAR(50)
);

INSERT INTO SalesOrders VALUES
(1, 'Amit Sharma', 'Delhi', 'Electronics', 'Laptop', 1, 55000, '2026-01-10', 'Credit Card', 'Riya'),
(2, 'Neha Verma', 'Mumbai', 'Electronics', 'Mobile', 2, 22000, '2026-01-12', 'UPI', 'Karan'),
(3, 'Rahul Mehta', 'Delhi', 'Furniture', 'Office Chair', 3, 4500, '2026-01-15', 'Cash', 'Riya'),
(4, 'Sneha Iyer', 'Bangalore', 'Electronics', 'Tablet', 1, 18000, '2026-01-18', 'UPI', 'Aman'),
(5, 'Arjun Singh', 'Mumbai', 'Furniture', 'Desk', 2, 7000, '2026-02-02', 'Credit Card', 'Karan'),
(6, 'Priya Nair', 'Chennai', 'Stationery', 'Notebook Pack', 10, 250, '2026-02-05', 'UPI', 'Aman'),
(7, 'Vikram Rao', 'Delhi', 'Electronics', 'Headphones', 4, 2500, '2026-02-08', 'Debit Card', 'Riya'),
(8, 'Meera Joshi', 'Pune', 'Furniture', 'Bookshelf', 1, 9000, '2026-02-10', 'Credit Card', 'Karan'),
(9, 'Kabir Khan', 'Bangalore', 'Stationery', 'Pen Set', 20, 100, '2026-02-12', 'Cash', 'Aman'),
(10, 'Ananya Das', 'Chennai', 'Electronics', 'Monitor', 2, 12000, '2026-02-15', 'UPI', 'Riya');

select * from SalesOrders

select CustomerName, City, ProductName from SalesOrders

select * from SalesOrders where City = 'Delhi'

select * from SalesOrders where ProductCategory = 'Electronics'

select * from SalesOrders where Quantity > 2

select * from SalesOrders where PaymentMode = 'UPI'

SELECT * 
FROM SalesOrders
ORDER BY OrderDate DESC;

SELECT * 
FROM SalesOrders
ORDER BY UnitPrice DESC;

select * from SalesOrders where City = 'Delhi' or City = 'Mumbai'

select * from SalesOrders where ProductCategory = 'Electronics' and Quantity > 1

alter table SalesOrders add TotalSales as (Quantity * UnitPrice)

select * from SalesOrders

select * from SalesOrders where TotalSales > 20000

select count(OrderID) as TotalOrders from SalesOrders

select sum(TotalSales) as TotalRevenue from SalesOrders

select avg(UnitPrice) as AveragePrice from SalesOrders

SELECT City, SUM(TotalSales) AS CitySale
FROM SalesOrders
GROUP BY City;

SELECT ProductCategory, SUM(TotalSales) AS ProductSale
FROM SalesOrders
GROUP BY ProductCategory;

SELECT SalesRep, COUNT(OrderID) AS SalesRepOrder FROM SalesOrders GROUP BY SalesRep

SELECT TOP 1 ProductName, UnitPrice
FROM SalesOrders
ORDER BY UnitPrice DESC;

SELECT ProductCategory, SUM(TotalSales) AS TotalSales
FROM SalesOrders
GROUP BY ProductCategory
HAVING SUM(TotalSales) > 20000;