-- 1.Total Revenue
SELECT SUM(total_price) AS Total_Revenue FROM sales_pizza ;

-- 2.Average Order Value
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS average_order_value FROM sales_pizza;

-- 3.Total Pizza’s sold
SELECT SUM(quantity )AS total_pizza_sold FROM sales_pizza;

-- 4.Total Orders
SELECT COUNT( DISTINCT order_id)  AS total_orders FROM sales_pizza;

-- 5.Average pizzas per order
SELECT SUM(quantity) / COUNT(DISTINCT order_id) AS avg_pizzas_per_order FROM sales_pizza;

-- 6.Daily Trends
SELECT DAYNAME(order_date) AS order_days ,COUNT(DISTINCT order_id) AS Total_orders 
FROM sales_pizza 
GROUP BY DAYNAME(order_date);

-- 7.Hourly Trends
SELECT HOUR(order_time) AS time_of_orders , COUNT(DISTINCT order_id) AS orders
FROM sales_pizza 
GROUP BY HOUR(order_time);

--8.Percentage of sales by pizza category
SELECT pizza_category , SUM(total_price) AS sales , SUM(total_price) * 100 / (SELECT SUM(total_price) FROM sales_pizza) AS percentage_sales 
FROM sales_pizza
GROUP BY pizza_category;

-- 9.Percentage of sales by pizza size
SELECT pizza_size , SUM(total_price) AS sales_of_pizza , SUM(total_price) * 100 / (SELECT SUM(total_price) FROM sales_pizza) AS percentage_sales
FROM sales_pizza
GROUP BY pizza_size
ORDER BY percentage_sales ;

-- 10.Total pizzas sold by pizza category
SELECT pizza_category , SUM(quantity) AS pizzas_sold FROM sales_pizza
GROUP BY pizza_category;

-- 11.Top 5 best sellers by total pizzas sold
SELECT pizza_name , SUM(quantity) AS pizzas_sold FROM sales_pizza
GROUP BY pizza_name
ORDER BY SUM(quantity) DESC 
LIMIT 5 ;

-- 12.Bottom 5 worst sellers by total pizzas sold
SELECT pizza_name , SUM(quantity) AS pizzas_sold FROM sales_pizza
GROUP BY pizza_name
ORDER BY SUM(quantity) 
LIMIT 5 ;
