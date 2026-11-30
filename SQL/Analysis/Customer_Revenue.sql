-- Which customers generated the highest total sales revenue? 
USE EcommerceAnalyticsDB;
GO

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue

FROM dbo.Customers c

INNER JOIN dbo.Orders o
    ON c.CustomerID = o.CustomerID

INNER JOIN dbo.OrderItems oi
    ON o.OrderID = oi.OrderID

WHERE o.OrderStatus <> 'Cancelled'

GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName

ORDER BY TotalRevenue DESC;


