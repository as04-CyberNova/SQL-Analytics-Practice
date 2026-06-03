create database SalesAnalyticsDB
use SalesAnalyticsDB

create table Sales(OrderID int primary key, ProductName varchar(100),
Category varchar(50), Region varchar(50), CustomerType varchar(50),
Quantity int, SalesAmount float, OrderDate date)

insert into Sales values
(1,'Laptop','Electronics','North','Regular',2,1200,'2024-01-05'),
(2,'Phone','Electronics','South','Premium',3,900,'2024-01-10'),
(3,'Shoes','Fashion','West','Regular',4,400,'2024-02-02'),
(4,'Watch','Accessories','East','Premium',1,300,'2024-02-15'),
(5,'Tablet','Electronics','North','Regular',2,600,'2024-03-01')

select * from Sales

select sum(SalesAmount) as TotalSales from Sales

select Region, sum(SalesAmount) as TotalSales from Sales group by Region

select Category, sum(SalesAmount) as TotalSales from Sales group by Category

select Month(OrderDate) as Month, sum(SalesAmount) as MonthlySales from Sales
group by Month(OrderDate) order by Month

select ProductName, sum(SalesAmount) as TotalSales from Sales 
group by ProductName order by TotalSales desc