-- Which customers placed orders, and when did they place them?
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.OrderStatus

FROM Customers

INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID

ORDER BY Orders.OrderDate;
