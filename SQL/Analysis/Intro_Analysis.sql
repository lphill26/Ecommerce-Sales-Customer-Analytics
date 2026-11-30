-- This SQL script contains queries to answer the following questions:
USE EcommerceAnalyticsDB;
GO

-- 1. How many customers are registered in the database?
SELECT COUNT(*) AS TotalCustomers
FROM dbo.Customers;


-- 2. Which products cost more than $100?
SELECT ProductName, UnitPrice
FROM dbo.Products
WHERE UnitPrice > 100.00;


-- 3. How many orders were placed in September 2025?
SELECT COUNT(*) AS TotalOrdersSeptember
FROM dbo.Orders
WHERE OrderDate >= '2025-09-01' AND OrderDate < '2025-10-01';