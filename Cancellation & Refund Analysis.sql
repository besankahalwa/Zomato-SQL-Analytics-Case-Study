------ PART 4  CANCELATION AND REFUND ANALYSIS 
---- Q1 What is the refund rate? 
SELECT COUNT(order_id) AS TOTAL_ORDERS,
COUNT(CASE
        WHEN order_status = 'Refunded'
        THEN order_id
    END) AS REFUNDED_ORDERS,
    ROUND(
        COUNT(CASE
            WHEN order_status = 'Refunded'
            THEN order_id
        END) * 100.0 / COUNT(order_id),
        2
    ) AS REFUND_RATE
FROM Orders$;
----- Q2 find the top 10 restaurants with the highest cancellation rates, considering restaurants with at least 30 orders.

SELECT TOP 10
    R.restaurant_id,
    R.restaurant_name,

    COUNT(O.order_id) AS TOTAL_ORDERS,

    COUNT(CASE
        WHEN O.order_status = 'Cancelled'
        THEN O.order_id
    END) AS CANCELLED_ORDERS,

    ROUND(
        COUNT(CASE
            WHEN O.order_status = 'Cancelled'
            THEN O.order_id
        END) * 100.0 /
        NULLIF(COUNT(O.order_id), 0),
        2
    ) AS CANCELLATION_RATE
FROM Restaurants$ AS R
INNER JOIN Orders$ AS O
    ON R.restaurant_id = O.restaurant_id
GROUP BY
    R.restaurant_id,
    R.restaurant_name
HAVING COUNT(O.order_id) >= 30
ORDER BY CANCELLATION_RATE DESC;
---- Q3 How much revenue is lost due to cancellations?
SELECT COUNT(order_id) AS Cancelled_Orders,SUM(order_amount - discount_amount)AS Revenue_Lost_Due_To_Cancellations
FROM Orders$
WHERE order_status = 'Cancelled';