USE final_project_ecommerce;

Show tables;

SELECT * FROM CUSTOMERS;

SELECT * FROM REGIONS;

SELECT * FROM PRODUCTS;

SELECT * FROM ORDERS;

SELECT * FROM ORDERDETAILS;

-- 2. Customer Insights
-- 2.1 Who are the top 10 customers by total revenue spent?
SELECT C.CustomerID, C.CustomerName, SUM(P.Price*OD.Quantity) AS revenue
FROM CUSTOMERS C
JOIN ORDERS O ON C.CustomerID = O.CustomerID
JOIN ORDERDETAILS OD ON O.OrderID = OD.OrderID
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY C.CustomerID, C.CustomerName
ORDER BY revenue DESC
LIMIT 10;

-- 2.2 What is the repeat customer rate?   --Repeat Customer rate = (Customers with more than One Order)/(Customers with atleast one order)
WITH T AS(
	SELECT CustomerID, Count(OrderID) AS No_of_Orders
	FROM ORDERS O
	GROUP BY CustomerID
)
SELECT COUNT(DISTINCT CASE WHEN No_of_Orders>1 THEN CustomerID END)/COUNT(DISTINCT CustomerID) AS repeat_customer_rate
FROM T;

-- 2.3 What is the average time between two consecutive orders for the same customer Region-wise?
WITH T AS(
	SELECT R.RegionID, R.RegionName, C.CustomerID, C.CustomerName, O.OrderDate, DATEDIFF(OrderDate, LAG(OrderDate) OVER (PARTITION BY C.CustomerID ORDER BY OrderDate)) AS days_difference
	FROM REGIONS R
	JOIN CUSTOMERS C ON R.RegionID = C.RegionID
	JOIN ORDERS O ON C.CustomerID = O.CustomerID
	ORDER BY R.RegionID, C.CustomerID, OrderDate)
SELECT RegionName, ROUND(AVG(days_difference),2) AS AvgDaysBetween
FROM T
GROUP BY RegionID
ORDER BY AvgDaysBetween;

-- 2.4 Customer Segment (based on total spend)
-- i) Platinum: Total Spend > 1500
-- ii) Gold: 1000–1500
-- iii) Silver: 500–999
-- iv) Bronze: < 500
WITH T AS (
	SELECT C.CustomerID, C.CustomerName, SUM(P.Price*OD.Quantity) AS TotalSpend
	FROM CUSTOMERS C
	JOIN ORDERS O ON C.CustomerID = O.CustomerID
	JOIN ORDERDETAILS OD ON O.OrderID = OD.OrderID
	JOIN PRODUCTS P ON P.ProductID = OD.ProductID
	GROUP BY C.CustomerID
)
SELECT CustomerName, TotalSpend,
CASE
	WHEN TotalSpend > 1500 THEN 'Platinum'
    WHEN TotalSpend BETWEEN 1000 AND 1500 THEN 'Gold'
    WHEN TotalSpend BETWEEN 500 AND 999 THEN 'Silver'
    ELSE 'Bronze'
END AS CustomerSegment
FROM T;
    
-- 2.5 What is the customer lifetime value (CLV)? CLV = Total Revenue Per Customer
SELECT C.CustomerID, C.CustomerName, SUM(P.Price*OD.Quantity) AS CLV
FROM CUSTOMERS C
JOIN ORDERS O ON C.CustomerID = O.CustomerID
JOIN ORDERDETAILS OD ON O.OrderID = OD.OrderID
JOIN PRODUCTS P ON P.ProductID = OD.ProductID
GROUP BY C.CustomerID
ORDER BY CLV DESC;