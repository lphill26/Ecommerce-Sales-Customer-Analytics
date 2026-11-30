-- Which customers purchased which products?

SELECT
    c.FirstName,
    c.LastName,
    o.OrderID,
    p.ProductName,
    oi.Quantity,
    oi.UnitPrice,
    (oi.Quantity * oi.UnitPrice) AS TotalSales

FROM Customers c

INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID

INNER JOIN OrderItems oi
    ON o.OrderID = oi.OrderID

INNER JOIN Products p
    ON oi.ProductID = p.ProductID

ORDER BY o.OrderID;
