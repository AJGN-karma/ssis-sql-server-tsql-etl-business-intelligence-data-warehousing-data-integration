USE HealthyYou;
GO
-- 1. Display all purchase records
SELECT *
FROM dbo.FactPurchase;
-- 2. Count total purchase records
SELECT COUNT(*) AS TotalPurchases
FROM dbo.FactPurchase;
-- 3. Display all items
SELECT *
FROM dbo.DimItem;
-- 4. Display all patients
SELECT *
FROM dbo.DimPatient;
-- 5. Calculate total sales amount
SELECT SUM([TotalAmount]) AS TotalSales
FROM dbo.FactPurchase;
-- 6. Find the highest-value purchase
SELECT TOP 1 *
FROM dbo.FactPurchase
ORDER BY [TotalAmount] DESC;
-- 7. Find the lowest-value purchase
SELECT TOP 1 *
FROM dbo.FactPurchase
ORDER BY [TotalAmount] ASC;
-- 8. Calculate total quantity ordered
SELECT SUM(QuantityOrdered) AS TotalQuantity
FROM dbo.FactPurchase;
-- 9. Group purchases by payment mode
SELECT
PaymentMode,
COUNT(*) AS NumberOfPurchases,
SUM([TotalAmount]) AS TotalSales
FROM dbo.FactPurchase
GROUP BY PaymentMode;
-- 10. Display purchases from highest to lowest amount
SELECT *
FROM dbo.FactPurchase
ORDER BY [TotalAmount] DESC;
-- 11. Find purchases made in 2010

SELECT *
FROM dbo.FactPurchase
WHERE PurchaseDate >= '2010-01-01'
AND PurchaseDate < '2011-01-01';
-- 12. Find the earliest purchase
SELECT TOP 1 *
FROM dbo.FactPurchase
ORDER BY PurchaseDate ASC;
-- 13. Calculate sales by purchase date
SELECT
PurchaseDate,
SUM([TotalAmount]) AS DailySales
FROM dbo.FactPurchase
GROUP BY PurchaseDate
ORDER BY PurchaseDate;
-- 14. Join FactPurchase with DimItem
SELECT
F.BillId,
F.ItemId,
D.ItemName,
F.QuantityOrdered,
F.[TotalAmount]
FROM dbo.FactPurchase AS F
LEFT JOIN dbo.DimItem AS D
ON F.ItemId = D.ItemId;
-- 15. Join FactPurchase with DimPatient
SELECT
F.BillId,
F.PatientId,
P.*,
F.QuantityOrdered,
F.[TotalAmount]
FROM dbo.FactPurchase AS F
LEFT JOIN dbo.DimPatient AS P
ON F.PatientId = P.PatientId;
-- 16. Check for missing values
SELECT *
FROM dbo.FactPurchase
WHERE BillId IS NULL
OR ItemId IS NULL
OR PatientId IS NULL
OR QuantityOrdered IS NULL
OR [TotalAmount] IS NULL
OR PurchaseDate IS NULL
OR PaymentMode IS NULL;
-- 17. Check for duplicate bill IDs
SELECT
BillId,
COUNT(*) AS DuplicateCount

FROM dbo.FactPurchase
GROUP BY BillId
HAVING COUNT(*) > 1;
-- 18. Check for negative quantities or amounts
SELECT *
FROM dbo.FactPurchase
WHERE QuantityOrdered < 0
OR [TotalAmount] < 0;
-- 19. Count items by item type
SELECT
ItemType,
COUNT(*) AS TotalItems
FROM dbo.DimItem
GROUP BY ItemType;
-- 20. Calculate average purchase amount
SELECT AVG([TotalAmount]) AS AveragePurchaseAmount
FROM dbo.FactPurchase;
GO