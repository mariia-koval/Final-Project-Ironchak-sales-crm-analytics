SELECT
    customer_id,
    order_date,
    YEAR  AS order_year,
    MONTH AS order_month
FROM orders
WHERE order_date IS NOT NULL
ORDER BY customer_id, order_date;