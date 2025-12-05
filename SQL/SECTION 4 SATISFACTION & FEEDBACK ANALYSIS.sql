-- SECTION 4: SATISFACTION & FEEDBACK ANALYSIS

CREATE OR REPLACE VIEW order_feedback_full AS
SELECT
    o.transaction_id,
    o.customer_id,
    o.product_id,
    o.order_date,
    o.year,
    o.month,
    o.weekday,
    o.is_weekend,
    o.revenue,
    o.order_status,
    o.shipping_method,
    o.payment_method,
    o.city,
    o.country,
    c.customer_segment,
    c.age,
    c.gender,
    c.income,
    p.product_category,
    p.product_brand,
    f.rating,
    f.feedback_category,
    f.comment
FROM orders o
LEFT JOIN feedback f
    ON o.transaction_id = f.transaction_id
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN products p
    ON o.product_id = p.product_id;
    
  -- Overall rating distribution
 SELECT 
    rating,
    COUNT(*) AS n_orders
FROM feedback
WHERE rating IS NOT NULL
GROUP BY rating
ORDER BY rating; 
  
-- Average rating by product category

SELECT 
    p.product_category,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY p.product_category
ORDER BY avg_rating DESC;

-- Average rating by product brand
SELECT 
    p.product_brand,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY p.product_brand
HAVING n_rated_orders >= 50   -- to avoid tiny samples
ORDER BY avg_rating DESC;

-- Average rating by shipping method
SELECT 
    o.shipping_method,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY o.shipping_method
ORDER BY avg_rating DESC;

-- Average rating by payment method
SELECT 
    o.payment_method,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY o.payment_method
ORDER BY avg_rating DESC;

-- Average rating by order status
SELECT 
    o.order_status,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY o.order_status
ORDER BY avg_rating DESC;

-- Average rating by country and customer segment

SELECT 
    o.country,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY o.country
ORDER BY avg_rating DESC;

-- By customer segment
SELECT 
    c.customer_segment,
    AVG(f.rating) AS avg_rating,
    COUNT(*) AS n_rated_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.rating IS NOT NULL
GROUP BY c.customer_segment
ORDER BY avg_rating DESC;

-- Feedback distribution
SELECT 
    feedback_category,
    COUNT(*) AS n_orders
FROM feedback
WHERE feedback_category IS NOT NULL
GROUP BY feedback_category
ORDER BY n_orders DESC;

-- Feedback × order status
SELECT 
    o.order_status,
    f.feedback_category,
    COUNT(*) AS n_orders
FROM orders o
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.feedback_category IS NOT NULL
GROUP BY o.order_status, f.feedback_category
ORDER BY o.order_status, n_orders DESC;

-- Feedback × shipping method (optional but nice)
SELECT 
    o.shipping_method,
    f.feedback_category,
    COUNT(*) AS n_orders
FROM orders o
JOIN feedback f
    ON o.transaction_id = f.transaction_id
WHERE f.feedback_category IS NOT NULL
GROUP BY o.shipping_method, f.feedback_category
ORDER BY o.shipping_method, n_orders DESC;
