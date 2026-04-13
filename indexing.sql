--Composite Index
CREATE INDEX IX_Orders_Customer_Date
ON Orders(CustomerId, OrderDate);

--Covering Index
CREATE INDEX IX_Orders_Covering
ON Orders(CustomerId)
INCLUDE (OrderDate, TotalAmount);

--Check Execution Plan
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT *
FROM Orders
WHERE CustomerId = 500;

--Performance Comparison Example
	-- Before Index
	SELECT *
	FROM Orders
	WHERE CustomerId = 500;

	-- After Index
	CREATE INDEX IX_Test ON Orders(CustomerId);

	SELECT *
	FROM Orders
	WHERE CustomerId = 500;


--Pagination Optimization
--Bad
SELECT *
FROM Orders
ORDER BY OrderDate
OFFSET 10000 ROWS FETCH NEXT 50 ROWS ONLY;

--Optimized (Keyset pagination)
SELECT TOP 50 *
FROM Orders
WHERE OrderDate < @LastDate
ORDER BY OrderDate DESC;