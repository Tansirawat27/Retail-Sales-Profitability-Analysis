use RetailSalesDB
-- Count unique returned and non-returned orders

SELECT
    CASE
        WHEN r.Order_ID IS NULL THEN 'Not Returned'
        ELSE 'Returned'
    END AS ReturnStatus,

    COUNT(DISTINCT o.Order_ID) AS TotalOrders

FROM dbo.orders AS o

LEFT JOIN dbo.returns AS r
    ON o.Order_ID = r.Order_ID

GROUP BY
    CASE
        WHEN r.Order_ID IS NULL THEN 'Not Returned'
        ELSE 'Returned'
    END;


    -- Calculate overall business performance

SELECT
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Profit) / SUM(Sales) * 100 AS ProfitMargin
FROM dbo.orders;


-- Analyze sales and profit by region

SELECT
    Region,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS ProfitMargin
FROM dbo.orders
GROUP BY Region
ORDER BY TotalSales DESC;

-- Analyze sales and profit by category

SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS ProfitMargin
FROM dbo.orders
GROUP BY Category
ORDER BY TotalSales DESC;

-- Find top 10 profitable products

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.orders
GROUP BY Product_Name
ORDER BY TotalProfit DESC;


-- Find top 10 loss-making products

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.orders
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;