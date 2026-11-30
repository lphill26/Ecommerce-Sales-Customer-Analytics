-- Identify high-value customers
SELECT 
c.FirstName,
c.LastName, 
COUNT(*) AS total_orders,
COUNT(oi.quantity) AS total_items_ordered,
SUM(oi.quantity * oi.UnitPrice) AS total_spent

FROM Customers c

JOIN Orders o
ON c.CustomerID = o.CustomerID

JOIN OrderItems oi
ON o.OrderID = oi.OrderID

WHERE o.OrderStatus <> 'Completed'

GROUP BY c.FirstName, c.LastName

HAVING SUM(oi.quantity * oi.UnitPrice) > 1000

ORDER BY total_spent DESC;


