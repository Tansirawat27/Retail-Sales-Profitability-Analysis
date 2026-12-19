SELECT COUNT(*) AS TotalRows
FROM dbo.Orders;

SELECT COUNT(*) AS MissingProfit
FROM dbo.Orders
WHERE Profit IS NULL;

SELECT Row_ID, Order_ID, Product_Name,
       Sales, Quantity, Discount, Profit
FROM dbo.Orders
WHERE Profit IS NULL;

UPDATE dbo.Orders
SET Profit = 19.188
WHERE Row_ID = 7345
AND Profit IS NULL;

SELECT Row_ID, Order_ID, Profit
FROM dbo.Orders
WHERE Row_ID = 7345;