-- Which customers made more than one purchase?

SELECT 
	c.CustomerID,
	c.FirstName,
	c.LastName,
	COUNT(o.OrderID) AS TotalOrders

	FROM Customers c

	INNER JOIN dbo.Orders o
		ON c.CustomerID = o.CustomerID
	
	WHERE o.OrderStatus <> 'Cancelled'

	GROUP BY c.CustomerID, c.FirstName, c.LastName

	HAVING COUNT(o.OrderID) > 1

	ORDER BY TotalOrders DESC;