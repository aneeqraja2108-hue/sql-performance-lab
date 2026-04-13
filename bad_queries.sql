--Example 1: No Index + Full Table Scan. It will have following problems
	--Full table scan
	--Slow on large data

SELECT *
FROM Orders
WHERE CustomerId = 500;

--Example 2: Use Functions in WHERE Clause. It will have following problems
	--Index not used
	--Full scan
SELECT *
FROM Orders
WHERE YEAR(OrderDate) = 2025;


--Example 3: Usage of SELECT *. It will have following problems
	--Unnecessary data load

SELECT *
FROM Customers;

--Example 4: N+1 Query Problem (Simulated)
SELECT *
FROM Orders;-- Then separate queries for each order (which is considered a bad practice)
