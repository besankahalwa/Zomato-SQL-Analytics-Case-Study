-------------- PART 2 CUSTOMER ANALYSIS
----Who are the top 20 customers by revenue?
SELECT TOP 20  C.[Customer_id ],C.Customer_name, SUM(order_amount)-SUM(discount_amount) AS REVENUE  from Customer$ as c
inner join Orders$ as o
on c.[Customer_id ]=o.customer_id 
WHERE order_status = 'Delivered'
GROUP BY C.[Customer_id ] ,C.Customer_name
ORDER BY SUM(order_amount)-SUM(discount_amount) DESC
----What percentage of revenue comes from top 10% customers by revenue? 

WITH COMBINE AS (
    SELECT
        C.[Customer_id ],
        C.Customer_name,
        SUM(O.order_amount) - SUM(O.discount_amount) AS REVENUE
    FROM Customer$ AS C
    INNER JOIN Orders$ AS O
        ON C.[Customer_id ] = O.customer_id
    WHERE O.order_status = 'Delivered'
    GROUP BY C.[Customer_id ], C.Customer_name
),
CTE AS (
    SELECT *,
        PERCENT_RANK() OVER (
            ORDER BY REVENUE DESC
        ) AS PERC_RANK
    FROM COMBINE
),
TOP_CUSTOMER AS (
    SELECT *
    FROM CTE
    WHERE PERC_RANK <= 0.1
)
SELECT
    SUM(REVENUE) AS TOP_CUST_REVENUE,
    (SELECT SUM(REVENUE) FROM COMBINE) AS TOTAL_REVENUE,
    ROUND(
        SUM(REVENUE) * 100.0 /
        (SELECT SUM(REVENUE) FROM COMBINE), 2
    ) AS REVENUE_CONTRIBUTION
FROM TOP_CUSTOMER;
----- Q3  Which acquisition channel brings the highest-value customers? ( HIGHEST VALUE CUSTOMER = AVG REVENUE PER CUSTOMER OF EACH AQUISITION CHANNEL)

WITH CUSTOMER_REVENUE AS (
    SELECT
        C.[Customer_id ],
        C.Customer_name,
        C.Acquisition_channel,
        SUM(O.order_amount) - SUM(O.discount_amount) AS REVENUE
    FROM Customer$ AS C
    INNER JOIN Orders$ AS O
        ON C.[Customer_id ] = O.customer_id
    WHERE O.order_status = 'Delivered'
    GROUP BY
        C.[Customer_id ],
        C.Customer_name,
        C.Acquisition_channel
)
SELECT
    Acquisition_channel,
    COUNT(*) AS TOTAL_CUSTOMERS,
    SUM(REVENUE) AS TOTAL_REVENUE,
    ROUND(AVG(1.0 * REVENUE), 2) AS AVG_REVENUE_PER_CUSTOMER
FROM CUSTOMER_REVENUE
GROUP BY Acquisition_channel
ORDER BY AVG_REVENUE_PER_CUSTOMER DESC;

----Q4 How many repeat customers do we have? 

WITH CUSTOMER_ORDERS AS (
    SELECT
        customer_id,
        COUNT(order_id) AS TOTAL_ORDERS
    FROM Orders$
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS TOTAL_REPEAT_CUSTOMERS
FROM CUSTOMER_ORDERS
WHERE TOTAL_ORDERS > 1;