-- Monthly Sales Revenue Analysis

SELECT
    YEAR(o.OrderDate) AS OrderYear,
    MONTH(o.OrderDate) AS OrderMonth,
    SUM(oi.Quantity * oi.UnitPrice) AS MonthlyRevenue

FROM dbo.Orders o

INNER JOIN dbo.OrderItems oi
    ON o.OrderID = oi.OrderID

WHERE o.OrderStatus <> 'Cancelled'

GROUP BY
    YEAR(o.OrderDate),
    MONTH(o.OrderDate)

ORDER BY
    OrderYear,
    OrderMonth;
