# Pizza Sales Analysis (SQL + Excel)

## Objective
Analyse one year (2015) of pizza sales to find key metrics and trends.

## Tools
MySQL Workbench, Excel

## KPIs
| KPI | Value |
|---|---|
| Total revenue | SELECT SUM(total_price) AS Total_Revenue FROM sales_pizza ; |
| Average order value |SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS average_order_value 
FROM sales_pizza;
 |
| Total pizzas sold | SELECT SUM(quantity )AS total_pizza_sold FROM sales_pizza; |
| Total orders | SELECT COUNT( DISTINCT order_id)  AS total_orders FROM sales_pizza; |
| Average pizzas per order | SELECT SUM(quantity) / COUNT(DISTINCT order_id) AS avg_pizzas_per_order 
FROM sales_pizza;
 |

## Key Insights
_In progress_

## Dashboard
_Coming soon_ 
