USE final_project_ecommerce;

Show tables;

SELECT * FROM CUSTOMERS;

SELECT * FROM REGIONS;

SELECT * FROM PRODUCTS;

SELECT * FROM ORDERS;

SELECT * FROM ORDERDETAILS;

-- View 1 : KPIs
CREATE VIEW vw_dashboard_kpi AS
SELECT ROUND(SUM(P.Price*OD.Quantity),2) AS TotalRevenue, 
	COUNT(DISTINCT O.OrderId) AS TotalOrders, 
    ROUND(SUM(P.Price*OD.Quantity) / COUNT(DISTINCT O.OrderId), 2) AS AverageOrderValue, 
    ROUND(SUM(CASE WHEN IsReturned = 1 THEN OD.Quantity END)/SUM(OD.Quantity)*100, 2) AS ReturnRate
FROM PRODUCTS p
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
JOIN ORDERS O ON O.OrderID = OD.OrderID;

-- View 2 : Total Revenue per Year / Month
CREATE VIEW vw_monthly_revenue AS 
SELECT year(O.OrderDate) AS YEAR, month(OrderDate) AS MONTH, SUM(P.Price*OD.Quantity) AS Total_revenue
FROM PRODUCTS p
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
JOIN ORDERS O ON OD.OrderID = O.OrderID
GROUP BY YEAR, MONTH
ORDER BY YEAR, MONTH;

-- View 3 : Revenue by Category
CREATE VIEW vw_category_sales AS
SELECT P.ProductName, P.Category, SUM(P.Price*OD.Quantity) AS Product_revenue
FROM PRODUCTS AS P
JOIN ORDERDETAILS OD ON P.ProductID = OD.ProductID
GROUP BY P.ProductName, P.Category
ORDER BY Product_revenue DESC;

-- View 4 : Top Products
CREATE VIEW vw_top_products5 AS
SELECT
    P.ProductID,
    P.ProductName,
    SUM(OD.Quantity) AS TotalQuantity,
    SUM(P.Price * OD.Quantity) AS TotalRevenue
FROM Products P
JOIN OrderDetails OD
ON P.ProductID = OD.ProductID
GROUP BY
    P.ProductID,
    P.ProductName
ORDER BY TotalRevenue DESC
LIMIT 5;
    
-- View 5 : Sales by Region
CREATE VIEW vw_region_sales AS
SELECT RegionName, SUM(P.Price*OD.Quantity) AS Revenue
FROM Regions R
JOIN Customers C ON R.RegionID = C.RegionID
JOIN Orders O ON O.CustomerID = C.CustomerID
JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY RegionName
ORDER BY Revenue DESC;

-- View 6 : Customer Segments
CREATE VIEW vw_customer_segments1 AS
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
	WHEN TotalSpend > 10000 THEN 'Platinum'
    WHEN TotalSpend BETWEEN 5000 AND 10000 THEN 'Gold'
    WHEN TotalSpend BETWEEN 2000 AND 4999 THEN 'Silver'
    ELSE 'Bronze'
END AS CustomerSegment
FROM T;

-- View 7 : Return Analysis
CREATE VIEW vw_return_analysis AS
SELECT P.Category, ROUND(SUM(CASE WHEN IsReturned = 1 THEN 1 ELSE 0 END)/COUNT(O.Orderid),2) AS ReturnRate
FROM Orders O
JOIN ORDERDETAILS OD ON O.Orderid = OD.Orderid
JOIN PRODUCTS P ON OD.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY ReturnRate DESC;

SHOW FULL TABLES WHERE Table_type = 'VIEW';