
-- Supply Chain Analysis using SQL :

SELECT * 
FROM dbo.retail_orders;

SELECT * 
FROM dbo.calendar_table;

---1. EXPLORATORY DATA ANALYSIS (EDA)---

--1.How many total orders were placed?--
SELECT COUNT(*) AS total_orders
FROM dbo.retail_orders;--9994--

--2.How many unique customers placed orders--
SELECT COUNT(DISTINCT(Customer_ID)) AS unique_customers
FROM dbo.retail_orders;--793--

--3.How many unique products were sold--
SELECT COUNT(DISTINCT(Product_ID)) AS unique_products
FROM dbo.retail_orders;

--4.What is the total sales, total quantity sold, and total profit--
SELECT ROUND(SUM(Sales),2) AS total_sales,
       SUM(Quantity) AS total_quantity_sold,
	   ROUND(SUM(Profit),2) AS total_profit
FROM  dbo.retail_orders;


--5.What is the date range of the dataset--
SELECT 
    MIN(Date) AS first_ord_date,
    MAX(Date) AS last_ord_date
FROM dbo.calendar_table;

--6.What are the monthly sales and profit trends over time--

SELECT c.Year, c.Month,
       SUM(r.Sales) AS monthly_sales,
       SUM(r.Profit) AS monthly_profit
FROM dbo.retail_orders AS r
JOIN dbo.calendar_table AS c
ON r.Order_Date = c.Date
GROUP BY c.Year, c.Month
ORDER BY c.Year, c.Month;

--7..Which product categories generated the highest sales--
SELECT  
    Category, 
	SUM(Sales) AS total_sales
FROM dbo.retail_orders
GROUP BY Category
ORDER BY total_sales DESC;


--8.Which sub-categories generated the highest profit--
SELECT 
    Sub_Category, 
	SUM(Profit) AS total_profit 
FROM dbo.retail_orders
GROUP BY Sub_Category
ORDER BY total_profit DESC;

--9.Which products were sold the most by quantity--
SELECT 
    Product_Name AS products,
    SUM(Quantity) AS total_quantity
FROM dbo.retail_orders
GROUP BY Product_Name
ORDER BY total_quantity DESC;

--10.Which products generated the highest sales revenue--
SELECT 
    Product_Name AS products,
    SUM(Sales) AS total_sales
FROM dbo.retail_orders
GROUP BY Product_Name
ORDER BY total_sales DESC;

--11.Which customer segment placed the most orders and generated the highest sales--
SELECT 
    Segment  AS customer_segment,
    COUNT(DISTINCT(Order_ID)) AS total_orders,
	SUM(Sales) AS total_sales
FROM dbo.retail_orders
GROUP BY Segment
ORDER BY total_sales DESC;

--12.Which regions generated the highest sales and profit--
SELECT 
    Region,
	SUM(Sales) AS total_sales,
	SUM(Profit) AS total_profit
FROM dbo.retail_orders
GROUP BY Region
ORDER BY total_sales DESC ,total_profit DESC;

--13.Which states or cities had the highest number of orders--
SELECT TOP 10 
    State ,
    City ,
    COUNT(DISTINCT Order_ID) AS total_orders
FROM dbo.retail_orders
GROUP BY State,City
ORDER BY total_orders DESC;


--14.Which ship mode was used the most--
SELECT 
    Ship_Mode,
	COUNT(DISTINCT Order_ID) AS total_orders
FROM dbo.retail_orders
GROUP BY Ship_Mode
ORDER BY total_orders DESC;


--15.How many orders were returned, and which categories had the most returns--
SELECT 
    Category,
	COUNT(DISTINCT Order_ID) AS total_returns
FROM dbo.retail_orders
WHERE Returned ='YES'
GROUP BY Category
ORDER BY total_returns DESC;

