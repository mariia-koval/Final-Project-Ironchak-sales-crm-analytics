USE ecommerce_crm;

-- 1) Shipping methods dimension
CREATE TABLE shipping_methods (
    shipping_method_id   INT AUTO_INCREMENT,
    shipping_method VARCHAR(50) NOT NULL,
    PRIMARY KEY (shipping_method_id)
) ENGINE=InnoDB;

-- 2) Payment methods dimension
CREATE TABLE payment_methods (
    payment_method_id   INT AUTO_INCREMENT,
    payment_method VARCHAR(50) NOT NULL,
    PRIMARY KEY (payment_method_id)
) ENGINE=InnoDB;

-- Insert unique shipping methods
INSERT INTO shipping_methods (shipping_method)
SELECT DISTINCT shipping_method
FROM orders
WHERE shipping_method IS NOT NULL;

-- Insert unique payment methods
INSERT INTO payment_methods (payment_method)
SELECT DISTINCT payment_method
FROM orders
WHERE payment_method IS NOT NULL;


select * from shipping_methods; 
select * from payment_methods; 

ALTER TABLE orders
ADD COLUMN shipping_method_id INT NULL,
ADD COLUMN payment_method_id  INT NULL;

SET SQL_SAFE_UPDATES = 0;

-- Link shipping
UPDATE orders o
JOIN shipping_methods s
  ON o.shipping_method = s.shipping_method
SET o.shipping_method_id = s.shipping_method_id;

-- Link payment
UPDATE orders o
JOIN payment_methods p
  ON o.payment_method = p.payment_method
SET o.payment_method_id = p.payment_method_id;

SET SQL_SAFE_UPDATES = 1;

SELECT 
    transaction_id,
    shipping_method,
    shipping_method_id,
    payment_method,
    payment_method_id
FROM orders
LIMIT 10;

ALTER TABLE orders
ADD CONSTRAINT fk_orders_shipping_method
    FOREIGN KEY (shipping_method_id)
    REFERENCES shipping_methods (shipping_method_id),
ADD CONSTRAINT fk_orders_payment_method
    FOREIGN KEY (payment_method_id)
    REFERENCES payment_methods (payment_method_id);
    
    ALTER TABLE orders
DROP COLUMN shipping_method,
DROP COLUMN payment_method;
    
    
    
    select * from orders;
    
    

