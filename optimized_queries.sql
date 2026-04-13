--Example 1: Add Index
CREATE INDEX IX_Orders_CustomerId ON Orders(CustomerId);

SELECT *
FROM Orders
WHERE CustomerId = 500;

--Example 2: Avoid Function in WHERE
SELECT *
FROM Orders
WHERE OrderDate >= '2025-01-01'
AND OrderDate < '2026-01-01';

--Example 3: Select Only Needed Columns
SELECT CustomerId, OrderDate, TotalAmount
FROM Orders;

--Example 4: JOIN Instead of N+1
SELECT o.OrderId, c.Name
FROM Orders o
JOIN Customers c ON o.CustomerId = c.CustomerId;