USE final_project_ecommerce;

Show tables;

SELECT * FROM CUSTOMERS;

SELECT * FROM REGIONS;

SELECT * FROM PRODUCTS;

SELECT * FROM ORDERS;

SELECT * FROM ORDERDETAILS;

-- 4.Temporal Trends
-- 4.1.What are the monthly sales trends over the past year?
SELECT YEAR(OrderDate) AS `Year`, 
	MONTH(OrderDate) AS `Month`,
    SUM(P.Price*OD.Quantity) AS Sales
FROM ORDERS O
JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
WHERE ORDERDATE >= current_date() - INTERVAL 24 MONTH
GROUP BY `Year`, `Month`
ORDER BY `Year`, `Month`;
    
-- 4.2.How does the average order value (AOV) change by month?
SELECT DATE_FORMAT(OrderDate, "%Y-%m") AS `Period`, 
    ROUND(SUM(P.Price*OD.Quantity) / COUNT(DISTINCT O.OrderID), 2) AS AOV
FROM ORDERS O
JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY `Period`
ORDER BY `Period`;

-- 5.Regional Insights
-- 5.1.Which regions have the highest order volume and which have the lowest?
SELECT RegionName, COUNT(OrderID) AS OrderVolume
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Regions R ON C.RegionID = R.RegionID
GROUP BY RegionName
ORDER BY OrderVolume DESC;

-- 5.2.What is the revenue per region and how does it compare across different regions?
SELECT RegionName, SUM(P.Price*OD.Quantity) AS Revenue
FROM Regions R
JOIN Customers C ON R.RegionID = C.RegionID
JOIN Orders O ON O.CustomerID = C.CustomerID
JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY RegionName
ORDER BY Revenue DESC;

-- Bonus Insight (5.1 + 5.2)
WITH T1 AS(
	SELECT RegionName, COUNT(OrderID) AS OrderVolume
	FROM Orders O
	JOIN Customers C ON O.CustomerID = C.CustomerID
	JOIN Regions R ON C.RegionID = R.RegionID
	GROUP BY RegionName
	ORDER BY OrderVolume DESC
), T2 AS (
	SELECT RegionName, SUM(P.Price*OD.Quantity) AS Revenue
	FROM Regions R
	JOIN Customers C ON R.RegionID = C.RegionID
	JOIN Orders O ON O.CustomerID = C.CustomerID
	JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
	JOIN PRODUCTS P ON OD.ProductID = P.ProductID
	GROUP BY RegionName
	ORDER BY Revenue DESC)
SELECT T1.RegionName, OrderVolume, Revenue
FROM T1
JOIN T2 ON T1.RegionName = T2.RegionName;

-- 6.Return & Refund Insights
-- 6.1.What is the overall return rate by product category?
SELECT P.Category, ROUND(SUM(CASE WHEN IsReturned = 1 THEN 1 ELSE 0 END)/COUNT(O.Orderid),2) AS ReturnRate
FROM Orders O
JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY ReturnRate DESC;

-- 6.2.What is the overall return rate by region?
SELECT R.RegionName, ROUND(SUM(CASE WHEN IsReturned = 1 THEN 1 ELSE 0 END)/COUNT(DISTINCT O.Orderid),2) AS ReturnRate
FROM Regions R
JOIN Customers C ON R.RegionID = C.RegionID
JOIN Orders O ON O.CustomerID = C.CustomerID
GROUP BY R.RegionName
ORDER BY ReturnRate DESC;

-- 6.3.Which customers are making frequent returns?
SELECT C.CustomerID, C.CustomerName, COUNT(O.OrderID) AS ReturnCount
FROM Orders O
JOIN Customers C ON C.CustomerID = O.CustomerID
WHERE IsReturned = 1
GROUP BY C.CustomerID, C.CustomerName
ORDER BY ReturnCount DESC
LIMIT 10;