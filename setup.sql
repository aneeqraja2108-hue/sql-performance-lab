-- Create Tables
CREATE TABLE Customers (
    CustomerId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100),
    Email NVARCHAR(100)
);

CREATE TABLE Orders (
    OrderId INT IDENTITY PRIMARY KEY,
    CustomerId INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(10,2)
);

CREATE TABLE OrderItems (
    OrderItemId INT IDENTITY PRIMARY KEY,
    OrderId INT,
    ProductName NVARCHAR(100),
    Quantity INT,
    Price DECIMAL(10,2)
);

-- Insert Sample Data (Large dataset)
SET NOCOUNT ON;

DECLARE @i INT = 1;

WHILE @i <= 10000
BEGIN
    INSERT INTO Customers (Name, Email)
    VALUES ('Customer ' + CAST(@i AS NVARCHAR), 'email' + CAST(@i AS NVARCHAR) + '@test.com');

    SET @i += 1;
END

-- Insert Orders
SET @i = 1;

WHILE @i <= 50000
BEGIN
    INSERT INTO Orders (CustomerId, OrderDate, TotalAmount)
    VALUES (
        ABS(CHECKSUM(NEWID())) % 10000 + 1,
        DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 365, GETDATE()),
        ABS(CHECKSUM(NEWID())) % 1000 + 50
    );

    SET @i += 1;
END