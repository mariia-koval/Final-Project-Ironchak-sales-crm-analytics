select * from orders;

-- Monthly Revenue “How much money did we earn every month from completed sales?”
SELECT 
    o.year, o.month,
    SUM(revenue) AS monthly_revenue,
    COUNT(transaction_id) AS monthly_transactions
FROM orders o
WHERE order_status = 'Delivered'
GROUP BY year, month
ORDER BY year, month;

-- Revenue by Country
SELECT 
    country,
    SUM(revenue) AS total_revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY country
ORDER BY total_revenue DESC;

-- Revenue by City
SELECT 
    city,
    SUM(revenue) AS total_amount
FROM orders
WHERE order_status = 'Delivered'
GROUP BY city
ORDER BY total_amount DESC;

-- Weekday vs Weekend Revenue
SELECT 
    year, month, 
    CASE WHEN DAYOFWEEK(order_date) IN (1,7) THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    SUM(revenue) AS total_amount,
    COUNT(transaction_id) AS transactions
FROM orders
WHERE order_status = 'Delivered'
GROUP BY 
year, month,
day_type
ORDER BY 
year, month, day_type;

-- Revenue by Customer Segment (join with customers)
SELECT 
    c.customer_segment,
    SUM(o.revenue) AS total_amount
FROM orders o
JOIN customers c USING (customer_id)
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_segment
ORDER BY total_amount DESC;

-- Top Product Categories

SELECT 
    p.product_category, p.product_brand,
    SUM(o.revenue) AS total_amount
FROM orders o
join products p on p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_category, p.product_brand
ORDER BY total_amount DESC
LIMIT 10;

-- Monthly AOV Average order value 

SELECT 
   year, month, 
    SUM(revenue) / COUNT(transaction_id) AS AOV
FROM orders
WHERE order_status = 'Delivered'
GROUP BY year, month
ORDER BY year, month;

-- Average Basket Size
SELECT 
    SUM(revenue) / COUNT(transaction_id) AS avg_basket_size
FROM orders
WHERE order_status = 'Delivered';

-- Average Quantity per Order
SELECT 
    SUM(quantity) / COUNT(transaction_id) AS avg_quantity_per_order
FROM orders
WHERE order_status = 'Delivered';

-- Monthly Avg Basket Size
SELECT 
    year, month,
    SUM(revenue) / COUNT(transaction_id) AS avg_basket_size
FROM orders
WHERE order_status = 'Delivered'
GROUP BY year, month
ORDER BY year, month;


-- Monthly Avg Quantity per Order
SELECT 
    year, month,
    SUM(quantity) / COUNT(transaction_id) AS avg_quantity_per_order
FROM orders
WHERE order_status = 'Delivered'
GROUP BY year, month
ORDER BY year, month;



