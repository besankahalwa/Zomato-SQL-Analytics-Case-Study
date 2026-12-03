-------  PART 1 REVENUE ANALYSIS 
---Q1 What is the total revenue? 
SELECT SUM(order_amount)-SUM(discount_amount) as revenue from Orders$
where order_status = 'Delivered'
--- Q2 What is the monthly revenue trend? 
SELECT YEAR(order_timestamp) AS ORDER_YEAR,MONTH(order_timestamp) AS ORDER_MONTH,SUM(order_amount)-SUM(discount_amount) as monthly_revenue
FROM Orders$
WHERE order_status = 'Delivered'
GROUP BY YEAR(order_timestamp),MONTH(order_timestamp)
ORDER BY YEAR(order_timestamp) ASC,MONTH(order_timestamp) ASC
----Q3 Which city contributes the highest revenue? 
SELECT TOP 1  c.City,SUM(order_amount)-SUM(discount_amount) AS max_city_revenue  from Customer$ as c
inner join Orders$ as o
on c.[Customer_id ]=o.customer_id 
WHERE order_status = 'Delivered'
GROUP BY c.City 
ORDER BY SUM(order_amount)-SUM(discount_amount) DESC
---- Q4 Which payment mode generates the most revenue? 
SELECT TOP 1 payment_mode,SUM(order_amount)-SUM(discount_amount) AS REVENUE FROM Orders$
WHERE order_status = 'Delivered'
GROUP BY payment_mode
---- Q5 What is the Average Order Value (AOV)? ( AOV = TOTAL REVENUE / NO.OF ORDER)
SELECT SUM(order_amount)-SUM(discount_amount) AS TOTAL_REVENUE , COUNT(Order_id) AS TOTAL_ORDER ,(SUM(order_amount)-SUM(discount_amount)) / COUNT(Order_id) AS AOV
FROM Orders$
WHERE order_status = 'Delivered'