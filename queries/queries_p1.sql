USE final_project_ecommerce;

Show tables;

SELECT * FROM CUSTOMERS;

SELECT * FROM REGIONS;

SELECT * FROM PRODUCTS;

SELECT * FROM ORDERS;

SELECT * FROM ORDERDETAILS;

-- 1. General Sales Insights
-- 1.1 What is the total revenue generated over the entire period?
SELECT SUM(P.Price*OD.Quantity) AS Total_revenue
FROM PRODUCTS p
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID;

-- 1.2 Revenue Excluding Returned Orders
SELECT SUM(P.Price*OD.Quantity) AS Total_revenue
FROM PRODUCTS p
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
JOIN ORDERS O ON OD.OrderID = O.OrderID
WHERE O.IsReturned = 0;

-- 1.3 Total Revenue per Year / Month
SELECT year(O.OrderDate) AS YEAR, month(OrderDate) AS MONTH, SUM(P.Price*OD.Quantity) AS Total_revenue
FROM PRODUCTS p
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
JOIN ORDERS O ON OD.OrderID = O.OrderID
GROUP BY YEAR, MONTH
ORDER BY YEAR, MONTH;

-- 1.4 Revenue by Product / Category
SELECT P.ProductName, P.Category, SUM(P.Price*OD.Quantity) AS Product_revenue
FROM PRODUCTS AS P
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
GROUP BY P.ProductName, P.Category
ORDER BY Product_revenue DESC;

-- 1.5 What is the average order value (AOV) across all orders?    AOV =  Total revenue / No. of Orders
WITH T AS(
	SELECT O.OrderID, SUM(P.Price*OD.Quantity) AS Order_revenue
	FROM ORDERS O
	JOIN ORDERDETAILS OD ON OD.OrderID = O.OrderID
	JOIN PRODUCTS P ON P.ProductID = OD.ProductID
	GROUP BY O.OrderID
)
SELECT AVG(Order_revenue) AS AverageOrderValue
FROM T;

-- 1.6 AOV per Year / Month
SELECT year(OrderDate) AS year, month(OrderDate) AS month, AVG(Order_revenue) AS AOV
FROM (
	SELECT O.OrderID, O.OrderDate, SUM(P.Price*OD.Quantity) AS Order_revenue
	FROM ORDERS O
	JOIN ORDERDETAILS OD ON OD.OrderID = O.OrderID
	JOIN PRODUCTS P ON P.ProductID = OD.ProductID
	GROUP BY O.OrderID
) AS T
GROUP BY year, month
ORDER BY year, month;

-- 1.7 What is the average order size by region?
WITH T AS(
	Select O.OrderID, R.RegionID, R.RegionName, SUM(Quantity) AS total_order_size
	FROM REGIONS R
	JOIN CUSTOMERS C ON R.RegionID = C.RegionID
	JOIN ORDERS O ON O.CustomerID = C.CustomerID
	JOIN ORDERDETAILS OD ON OD.OrderID = O.OrderID
	JOIN PRODUCTS P ON P.ProductID = OD.ProductID
	GROUP BY O.OrderID, R.RegionID
)
SELECT R.RegionName, AVG(total_order_size)
FROM T
JOIN REGIONS R ON T.RegionID=R.RegionID
GROUP BY R.RegionName;