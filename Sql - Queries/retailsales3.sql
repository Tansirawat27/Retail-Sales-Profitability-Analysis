USE RetailSalesDB;


SELECT 'Orders' AS TableName, COUNT(*) AS TotalRows
FROM dbo.orders

UNION ALL

SELECT 'Returns', COUNT(*)
FROM dbo.returns

UNION ALL

SELECT 'People', COUNT(*)
FROM dbo.people;

SELECT * 
FROM dbo.people;

SELECT *
FROM dbo.people
WHERE column1 = 'Person'
AND column2 = 'Region';

DELETE FROM dbo.people
WHERE column1 = 'Person'
AND column2 = 'Region';

SELECT *
FROM dbo.people;



EXEC sp_rename 'dbo.people.column1', 'Person', 'COLUMN';

EXEC sp_rename 'dbo.people.column2', 'Region', 'COLUMN';


SELECT
    o.Order_ID,
    o.Customer_Name,
    o.Sales,
    r.Returned
FROM dbo.orders AS o
INNER JOIN dbo.returns AS r
ON o.Order_ID = r.Order_ID;

SELECT COUNT(DISTINCT Order_ID) AS UniqueReturnedOrders
FROM dbo.returns;


-- Show all orders and their return status

SELECT
    o.Order_ID,
    o.Customer_Name,
    o.Sales,
    r.Returned
FROM dbo.orders AS o
LEFT JOIN dbo.returns AS r
ON o.Order_ID = r.Order_ID;

-- Find orders that were not returned

SELECT
    o.Order_ID,
    o.Customer_Name,
    o.Sales
FROM dbo.orders AS o
LEFT JOIN dbo.returns AS r
ON o.Order_ID = r.Order_ID
WHERE r.Order_ID IS NULL;