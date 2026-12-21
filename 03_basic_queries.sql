use ecommerce_analytics;
-- Q1: Which products have never been ordered?
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
-- Explanation:
-- LEFT JOIN returns all products, even if they have no matching order item.
-- When no matching order exists, the order item columns become NULL.
-- IS NULL filters those products.

-- Q2: Find all orders placed in the last 30 days, sorted from highest order amount to lowest.
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    SUM(oi.quantity * oi.price_at_purchase) AS total_amount
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
  AND o.order_date <= CURDATE()
GROUP BY o.order_id, o.customer_id, o.order_date
ORDER BY total_amount DESC;

-- Explanation:
-- WHERE filters orders placed within the last 30 days.
-- DATE_SUB() subtracts 30 days from today's date.
-- ORDER BY total_amount DESC sorts the highest amount first.

-- Q3: Display all orders along with the customer's name and the payment method they used.
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    o.order_status,
    p.payment_method,
    p.amount,
    p.payment_status
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN payments p
ON o.order_id = p.order_id;

-- Explanation:
-- orders contains the order details.
-- customers contains customer information.
-- payments contains payment information.
-- INNER JOIN connects matching records using their related IDs.

-- Q4: Calculate total revenue and total quantity sold for each product category.
-- Assumed tables: products, order_items
SELECT
    c.category_name,
    SUM(oi.quantity * oi.price_at_purchase) AS total_revenue,
    SUM(oi.quantity) AS total_quantity_sold
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
INNER JOIN order_items oi
ON p.product_id = oi.product_id
INNER JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC;

-- Explanation:
-- quantity * price calculates the revenue for each order item.
-- SUM() calculates total revenue and quantity.
-- GROUP BY p.category groups products by category.

-- Q5: Find the top 5 highest-spending customers in the e-commerce business.
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.quantity * oi.price_at_purchase) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;

-- Explanation:
-- SUM(o.total_amount) calculates the total spending of each customer.
-- GROUP BY groups orders belonging to each customer.
-- ORDER BY total_spent DESC puts the highest spenders first.
-- LIMIT 5 displays only the top five.

-- Q6: Find customers who have placed more than 2 orders.
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 2;

-- Explanation:
-- COUNT() counts the orders placed by each customer.
-- GROUP BY groups the orders by customer.
-- HAVING filters the groups after aggregation.

-- Q7: Categorize orders as Small, Medium, or Large based on their order value.
-- Assumed thresholds:
-- Small: Less than ₹1,000
-- Medium: ₹1,000 to ₹5,000
-- Large: Greater than ₹5,000
SELECT
    order_id,
    total_amount,
    CASE
        WHEN total_amount < 1000 THEN 'Small'
        WHEN total_amount <= 5000 THEN 'Medium'
        ELSE 'Large'
    END AS order_category
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.price_at_purchase) AS total_amount
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id
) AS order_totals;

-- Explanation:
-- CASE WHEN checks conditions one by one and returns a category based on the matching condition.

-- Q8 : Count how many orders fall into each category.
SELECT
    CASE
        WHEN total_amount < 1000 THEN 'Small'
        WHEN total_amount <= 5000 THEN 'Medium'
        ELSE 'Large'
    END AS order_category,
    COUNT(*) AS total_orders
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.price_at_purchase) AS total_amount
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id
) AS order_totals
GROUP BY order_category;

-- Explanation:
-- CASE assigns each order to a category.
-- COUNT(*) counts the orders.
-- GROUP BY groups orders with the same category.

-- Q9: Find products whose price is higher than the average price of all products.
SELECT product_id,
       product_name,
       price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- Q10: Find total completed payment amount and
-- transaction count for each payment method.
SELECT
    payment_method,
    SUM(amount) AS total_payment,
    COUNT(payment_id) AS total_transactions
FROM payments
WHERE payment_status = 'Completed'
GROUP BY payment_method
ORDER BY total_payment DESC;

-- Explanation:
-- The inner query executes logically to calculate the average price of all products:
SELECT AVG(price)
FROM products;

-- Suppose the average price is ₹2,000.
-- The outer query retrieves products whose price is greater than ₹2,000.