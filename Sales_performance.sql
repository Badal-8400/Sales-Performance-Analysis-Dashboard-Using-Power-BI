-- CREATE PIZZA_DB DATABASE --
-- CREATING TABLE FOR IMPORT CSV FILE--
DROP TABLE IF EXISTS pizza_sales;
CREATE TABLE pizza_sales(
         pizza_id serial primary Key,
		 order_id INT,
		 pizza_name_id VARCHAR(50),
		 quantity INT,
		 order_date date,
		 order_time time,
		 unit_price FLOAT,
		 total_price FLOAT,
		 pizza_size VARCHAR(50),
		 pizza_category VARCHAR(50),
		 pizza_ingredients VARCHAR(110),
		 pizza_name VARCHAR(60)
);
-- CHANGE THE DATATYPE OF order_date column--
ALTER TABLE pizza_sales
ALTER COLUMN order_date type varchar(40);F
select * from pizza_sales;

-- Problem Statement --
-- KPI's REQUIREMENT --
-- 1. Total Revenue = The Sum of the total price of all pizza orders.
       SELECT SUM(total_price * quantity) as Total_Revenue FROM pizza_sales;

-- 2. Average Order Value = The Average amount spent per order, calculate by dividing the total revenue by the total number of orders.
      SELECT AVG(total_pri) FROM pizza_sales;
	  
--3. Total Pizzas Sold
      SELECT SUM(quantity) AS Total_pizza_sold FROM pizza_sales

--4. Total Orders
      SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales

--5. Average Pizzas Per Order
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales

-- B. Daily Trend for Total Orders
SELECT DATENAME(DW, order_date) AS order_day, COUNT(DISTINCT order_id) AS total_orders 
FROM pizza_sales
GROUP BY DATENAME(DW, order_date)

-- C. Monthly Trend for Orders
select DATENAME(MONTH, order_date) as Month_Name, COUNT(DISTINCT order_id) as Total_Orders
from pizza_sales
GROUP BY DATENAME(MONTH, order_date)


-- D. % of Sales by Pizza Category
SELECT pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category

-- E. % of Sales by Pizza Size
SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size

-- F. Total Pizzas Sold by Pizza Category
SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC

--G. Top 5 Pizzas by Revenue
SELECT pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC

-- H. Bottom 5 Pizzas by Revenue
SELECT  pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC

-- I. Top 5 Pizzas by Quantity
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC

-- J. Bottom 5 Pizzas by Quantity
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC

-- K. Top 5 Pizzas by Total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC

-- L. Borrom 5 Pizzas by Total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC

-- END --
