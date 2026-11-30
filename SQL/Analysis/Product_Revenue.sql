-- Which product category generates the highest revenue?
SELECT
	Categories.CategoryID,
	Categories.CategoryName,
	SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue

	FROM dbo.Categories
	INNER JOIN dbo.Products
		ON Categories.CategoryID = Products.CategoryID

		INNER JOIN dbo.OrderItems oi
		ON Products.ProductID = oi.ProductID

		INNER JOIN dbo.Orders o
		ON oi.OrderID = o.OrderID

		WHERE o.OrderStatus <> 'Cancelled'

		GROUP BY

		Categories.CategoryID,
		Categories.CategoryName

		ORDER BY TotalRevenue DESC;