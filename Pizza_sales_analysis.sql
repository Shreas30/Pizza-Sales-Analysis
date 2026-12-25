--1.Total Revenue
SELECT SUM(total_price) AS Total_Revenue FROM sales_pizza ;

--2.Average Order Value
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS average_order_value FROM sales_pizza;

--3.Total Pizza’s sold
SELECT SUM(quantity )AS total_pizza_sold FROM sales_pizza;

--4.Total Orders
SELECT COUNT( DISTINCT order_id)  AS total_orders FROM sales_pizza;

--5.Average pizzas per order
SELECT SUM(quantity) / COUNT(DISTINCT order_id) AS avg_pizzas_per_order FROM sales_pizza;
