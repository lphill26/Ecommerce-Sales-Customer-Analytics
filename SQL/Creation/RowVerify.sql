
SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords
FROM Customers

UNION ALL

SELECT 'Categories', COUNT(*) FROM Categories

UNION ALL

SELECT 'Products', COUNT(*) FROM Products

UNION ALL

SELECT 'Orders', COUNT(*) FROM Orders

UNION ALL

SELECT 'OrderItems', COUNT(*) FROM OrderItems

UNION ALL

SELECT 'Payments', COUNT(*) FROM Payments;
