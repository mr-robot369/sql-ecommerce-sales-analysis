USE final_project_ecommerce;

Show tables;

SELECT * FROM CUSTOMERS;

SELECT * FROM REGIONS;

SELECT * FROM PRODUCTS;

SELECT * FROM ORDERS;

SELECT * FROM ORDERDETAILS;

-- 3. Product & Order Insights
-- 3.1 What are the top 10 most sold products (by quantity)?
SELECT P.ProductID, P.ProductName, SUM(Quantity) AS TotalQuantity
FROM PRODUCTS P
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
Group by P.ProductID, P.ProductName
ORDER By TotalQuantity DESC
Limit 10;

-- 3.2 What are the top 10 most sold products (by revenue)?
SELECT P.ProductID, P.ProductName, SUM(Price*Quantity) AS TotalRevenue
FROM PRODUCTS P
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
Group by P.ProductID, P.ProductName
ORDER By TotalRevenue DESC
Limit 10;

-- Overall return rate
SELECT SUM(CASE WHEN IsReturned = 1 THEN OD.Quantity END)/SUM(OD.Quantity) AS ReturnRate
FROM ORDERDETAILS OD
JOIN ORDERS O ON O.OrderID = OD.OrderID;

-- 3.3 Which products have the highest return rate?  [Return rate = (Returned Quantity)/(Total Quantity)
SELECT P.ProductID, P.ProductName, SUM(CASE WHEN IsReturned = 1 THEN OD.Quantity END)/SUM(OD.Quantity) AS ReturnRate
FROM PRODUCTS P
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
JOIN ORDERS O ON O.OrderID = OD.OrderID
Group by P.ProductID, P.ProductName
ORDER By ReturnRate DESC
Limit 10;
-- --------------------------------------------------------------- OR --------------------------------------------------------------- 
WITH T AS(
	SELECT P.ProductID, P.ProductName, SUM(CASE WHEN IsReturned = 1 THEN OD.Quantity END) AS TotalQtyReturned, SUM(OD.Quantity) AS TotalQty
	FROM PRODUCTS P
	JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
	JOIN ORDERS O ON O.OrderID = OD.OrderID
	Group by P.ProductID, P.ProductName
)
SELECT ProductID, ProductName, TotalQtyReturned/TotalQty AS ReturnRate
FROM T
ORDER By ReturnRate DESC
Limit 10;
-- --------------------------------------------------------------- OR --------------------------------------------------------------- 
WITH RETURNED AS(
	SELECT P.ProductID, P.ProductName, SUM(OD.Quantity) AS TotalQtyReturned
	FROM PRODUCTS P
	JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
	JOIN ORDERS O ON O.OrderID = OD.OrderID
    WHERE IsReturned = 1
	Group by P.ProductID, P.ProductName
),
SOLD AS(
	SELECT P.ProductID, P.ProductName, SUM(OD.Quantity) AS TotalQty
	FROM PRODUCTS P
	JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
	JOIN ORDERS O ON O.OrderID = OD.OrderID
	Group by P.ProductID, P.ProductName
)
SELECT P.ProductName, TotalQtyReturned/TotalQty AS ReturnRate
FROM PRODUCTS P
JOIN RETURNED R ON P.ProductID = R.ProductID
JOIN SOLD S ON P.ProductID = S.ProductID
ORDER By ReturnRate DESC
Limit 10;

-- 3.4 Return Rate by Category
SELECT P.CATEGORY, SUM(CASE WHEN IsReturned = 1 THEN Quantity END)/SUM(Quantity) AS CategoryReturnRate
FROM PRODUCTS P
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
JOIN ORDERS O ON O.OrderID = OD.OrderID
GROUP BY CATEGORY
ORDER BY CategoryReturnRate DESC
LIMIT 10;

-- 3.5 What is the average price of products per region?   [Avg Price = (Total Revenue)/(Total Quantity)]
SELECT RegionName, ROUND(SUM(OD.Quantity*P.Price) / SUM(OD.Quantity),2) AS AvgPrice
FROM ORDERS O 
JOIN CUSTOMERS C ON C.CustomerID = O.CustomerID
JOIN REGIONS R ON R.RegionID = C.RegionID
JOIN ORDERDETAILS OD ON O.OrderID = OD.OrderID
JOIN PRODUCTS P ON OD.ProductID = P.ProductID 
GROUP BY RegionName
ORDER By AvgPrice DESC;

-- 3.6 What is the sales trend for each product category?
SELECT date_format(OrderDate,"%Y-%m") AS PERIOD, P.Category, SUM(OD.Quantity*P.Price) AS TotalRevenue
FROM ORDERS O 
JOIN ORDERDETAILS OD ON O.OrderID = OD.OrderID
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY PERIOD, P.Category
ORDER BY PERIOD, P.Category;