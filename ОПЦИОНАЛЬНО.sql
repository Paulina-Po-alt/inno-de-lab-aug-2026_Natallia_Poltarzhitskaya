SELECT
    c.first_name || ' ' || c.last_name AS full_name,
    COUNT(o.order_id) AS order_count,
    SUM(o.amount) AS total_amount,
    c.country
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.country
HAVING COUNT(o.order_id) >= 2
   AND EXISTS (
       SELECT 1
       FROM shippings s
       WHERE s.customer = c.customer_id
         AND s.status = 'Delivered'
   );