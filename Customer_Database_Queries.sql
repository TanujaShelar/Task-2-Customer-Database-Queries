CREATE DATABASE customer_database;
USE customer_database;
USE customer_database;

SELECT 
    *
FROM
    superstore
LIMIT 5;
USE customer_database;

SELECT 
    *
FROM
    superstore
LIMIT 5;
USE customer_database;

SELECT 
    `Customer ID`,
    `Customer Name`,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Spending
FROM
    superstore
GROUP BY `Customer ID` , `Customer Name`
ORDER BY Total_Spending DESC
LIMIT 5;
SELECT 
    Region,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Sales
FROM
    superstore
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT 
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))) / COUNT(DISTINCT `Order ID`),
            2) AS Average_Order_Size
FROM
    superstore;
    USE customer_database;

SELECT 
    Region,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Sales,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))) / COUNT(DISTINCT `Order ID`),
            2) AS Average_Order_Size
FROM
    superstore
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT 
    `Product ID`,
    `Product Name`,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Sales
FROM
    customer_database.superstore
GROUP BY `Product ID` , `Product Name`
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT 
    Category,
    ROUND(SUM(CAST(Profit AS DECIMAL (12 , 2 ))),
            2) AS Total_Profit
FROM
    customer_database.superstore
GROUP BY Category
ORDER BY Total_Profit DESC
LIMIT 1;
SELECT 
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Sales,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))) / COUNT(DISTINCT `Customer ID`),
            2) AS Average_Customer_Spending
FROM
    customer_database.superstore;
SELECT 
    `Customer ID`,
    `Customer Name`,
    ROUND(SUM(CAST(Profit AS DECIMAL (12 , 2 ))),
            2) AS Total_Profit
FROM
    customer_database.superstore
GROUP BY `Customer ID` , `Customer Name`
ORDER BY Total_Profit DESC
LIMIT 5;
SELECT 
    Segment,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Sales,
    COUNT(DISTINCT `Customer ID`) AS Customers
FROM
    customer_database.superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;
SELECT 
    Category,
    ROUND(SUM(CAST(Sales AS DECIMAL (12 , 2 ))), 2) AS Total_Sales,
    ROUND(SUM(CAST(Profit AS DECIMAL (12 , 2 ))),
            2) AS Total_Profit
FROM
    customer_database.superstore
GROUP BY Category
ORDER BY Total_Sales DESC;