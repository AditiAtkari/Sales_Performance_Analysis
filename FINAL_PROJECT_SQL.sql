
--                                      1.SQL Task – Data Extraction & Manipulation

CREATE DATABASE FP;
USE FP;

SELECT * FROM mytable LIMIT 10;


-- - Retrieve total sales per region.
SELECT Region, SUM(Sales) AS Total_Sales
FROM mytable
GROUP BY Region
ORDER BY Total_Sales DESC;



-- - Find the top 5 best-selling products.
SELECT product_name, SUM(Sales) AS total_sales
FROM mytable
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;



-- - Calculate monthly revenue.
SELECT YEAR(order_date),
MONTH(order_date),
SUM(Sales)
FROM mytable
GROUP BY YEAR(order_date), MONTH(order_date);



-- - Identify repeat customers.
SELECT Customer_ID, COUNT(DISTINCT Order_ID) AS Order_Count
FROM mytable 
GROUP BY Customer_ID 
HAVING COUNT(DISTINCT Order_ID) > 1;



-- - Find average order value per region.
SELECT Region, SUM(Sales) / COUNT(DISTINCT Order_ID) AS Avg_Order_Value 
FROM mytable GROUP BY Region;



-- - Determine peak sales hour in a day.
SELECT Order_Date, SUM(Sales) AS Total_Sales 
FROM mytable 
GROUP BY Order_Date 
ORDER BY Total_Sales DESC 
LIMIT 1;



-- - Rank products by sales within each category.
SELECT Category, Product_Name, SUM(Sales) AS Total_Sales, 
RANK() OVER (PARTITION BY Category ORDER BY SUM(Sales) DESC) AS Rank_in_Category 
FROM mytable 
GROUP BY Category, Product_Name;

