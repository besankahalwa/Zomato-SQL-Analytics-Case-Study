------------PART 3 RESTURANT PERFORMANCE
--- Q1 Which restaurants generate the highest revenue? 
SELECT
    R.restaurant_id,
    R.restaurant_name,
    COUNT(O.order_id) AS TOTAL_ORDERS,
    SUM(O.order_amount) - SUM(O.discount_amount) AS TOTAL_REVENUE
FROM Restaurants$ AS R
INNER JOIN Orders$ AS O
    ON R.restaurant_id = O.restaurant_id
WHERE O.order_status = 'Delivered'
GROUP BY
    R.restaurant_id,
    R.restaurant_name
ORDER BY TOTAL_REVENUE DESC;
---- Q2 Which restaurants receive the most orders? 
SELECT TOP 10
    R.restaurant_id,
    R.restaurant_name,
    COUNT(O.order_id) AS TOTAL_ORDERS
FROM Restaurants$ AS R
INNER JOIN Orders$ AS O
    ON R.restaurant_id = O.restaurant_id
WHERE O.order_status = 'Delivered'
GROUP BY
    R.restaurant_id,
    R.restaurant_name
ORDER BY TOTAL_ORDERS DESC;
---- Q3  Which cuisines are most popular? 
SELECT
    R.cuisine,
    COUNT(O.order_id) AS TOTAL_ORDERS,
    COUNT(DISTINCT O.customer_id) AS UNIQUE_CUSTOMERS,
    SUM(O.order_amount) - SUM(O.discount_amount) AS TOTAL_REVENUE
FROM Restaurants$ AS R
INNER JOIN Orders$ AS O
    ON R.restaurant_id = O.restaurant_id
WHERE O.order_status = 'Delivered'
GROUP BY R.cuisine
ORDER BY TOTAL_ORDERS DESC;