-- Step 1: Creating indexes on frequently filtered columns
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_payments_status ON payments(payment_status);

-- Step 2: Reusable view for monthly revenue (excluding cancelled orders)
CREATE OR REPLACE VIEW vw_monthly_revenue AS
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.price_at_purchase) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;
-- for checking view query
SELECT * FROM vw_monthly_revenue;

-- Step 3: Stored procedure to fetch orders for any customer
DELIMITER //

CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
BEGIN
    SELECT 
        o.order_id,
        o.order_date,
        o.order_status,
        p.payment_method,
        p.amount,
        p.payment_status
    FROM orders o
    LEFT JOIN payments p ON o.order_id = p.order_id
    WHERE o.customer_id = p_customer_id
    ORDER BY o.order_date DESC;
END //

DELIMITER ;
-- Test it by calling the procedure for customer 1
CALL GetCustomerOrders(1);

-- Step 4: Safe transaction example (all-or-nothing)
START TRANSACTION;

-- Pretend we update an order's status
UPDATE orders
SET order_status = 'Pending'
WHERE order_id = 1;

-- Check the temporary change
SELECT order_id, order_status FROM orders WHERE order_id = 1;

-- Undo the change so original data is completely safe
ROLLBACK;

-- Verify the order returned to its original status
SELECT order_id, order_status FROM orders WHERE order_id = 1;