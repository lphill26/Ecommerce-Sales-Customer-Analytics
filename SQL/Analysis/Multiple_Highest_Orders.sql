-- Which customers have spent the most money, and how many orders have they placed?
SELECT 
	c.FirstName,
	c.LastName,
	oi.Quantity,
	oi.UnitPrice,
	COUNT(DISTINCT o.OrderID) AS TotalOrders,
	SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue,
	AVG(oi.Quantity * oi.UnitPrice) AS TotalAverage

	FROM Customers c

	INNER JOIN Orders o
		ON c.CustomerID = o.CustomerID

		INNER JOIN OrderItems oi
		ON o.OrderID = oi.OrderID

	    WHERE o.OrderStatus <> 'Cancelled'

	GROUP BY c.FirstName, c.LastName, oi.Quantity, oi.UnitPrice

	ORDER BY TotalRevenue DESC;