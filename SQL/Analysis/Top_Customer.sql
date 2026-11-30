-- Which customer has the highest revenue?
USE EcommerceAnalyticsDB

GO

WITH CustomerRevenue AS (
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
), 
RankedCustomers AS (
    SELECT 
        CustomerID,
        FirstName,
        LastName,
        TotalRevenue,
        RANK() OVER (ORDER BY TotalRevenue DESC) AS RankedRevenue
    FROM CustomerRevenue
)
SELECT
    CustomerID,
    FirstName,
    LastName,
    TotalRevenue,
    RankedRevenue
FROM RankedCustomers
WHERE RankedRevenue = 1;