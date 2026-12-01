-- Calculates the percentage of one-time and repeat buyers based on delivered orders.
-- Evaluates the prevalence of repeat purchasing within the customer base.

WITH c_type AS
(
SELECT
    COUNT(DISTINCT o.order_id) AS no_of_orders,
    CASE 
        WHEN COUNT(DISTINCT o.order_id) = 1 
        THEN 'one_time'
        ELSE 'repeat'
    END AS customer_type,
    c.customer_unique_id
FROM olist_project.orders AS o
JOIN olist_project.customers AS c
ON o.customer_id = c.customer_id
WHERE order_status = 'delivered'
GROUP BY c.customer_unique_id
)
SELECT 
    customer_type,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS customer_pct
FROM c_type
GROUP BY customer_type;