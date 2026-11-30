-- Which product category generates the highest revenue?
SELECT
    p.ProductName,
    c.CategoryName,
    SUM(oi.Quantity) AS TotalQuantitySold, 
    SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue

    FROM Products p
    
    JOIN Categories c
    ON p.CategoryID = c.CategoryID

    JOIN OrderItems oi
    ON p.ProductID = oi.ProductID

    JOIN Orders o
    ON oi.OrderID = o.OrderID

    WHERE o.OrderStatus <> 'Completed'

    GROUP BY p.ProductName, c.CategoryName

    ORDER BY TotalRevenue DESC;