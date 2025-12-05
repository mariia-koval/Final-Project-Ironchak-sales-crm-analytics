-- PRODUCT & CATEGORY ANALYSIS 

-- Top Product Categories

SELECT 
    p.product_category,
    SUM(o.revenue) AS total_amount
FROM orders o
join products p on p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_category, p.product_brand
ORDER BY total_amount DESC
LIMIT 10;

-- Revenue by brand
SELECT 
    p.product_brand,
    SUM(o.revenue) AS total_amount
FROM orders o
join products p on p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY  p.product_brand
ORDER BY total_amount DESC
LIMIT 10;

-- Category × Segment (RFM later uses this!)
SELECT
    c.customer_segment, p.product_category,
    SUM(o.revenue) AS total_amount
FROM orders o
JOIN customers c on c.customer_id = o.customer_id
JOIN products p on p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_segment, p.product_category
ORDER BY c.customer_segment, total_amount DESC;

-- Category × Country
SELECT
    o.country,
    p.product_category,
    SUM(o.revenue) AS total_amount
FROM orders o
JOIN products p on p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY o.country, p.product_category
ORDER BY o.country, total_amount DESC;