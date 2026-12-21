-- Q1 (Aggregations & Joins):
-- Management wants to see category performance. Display each category_name, 
-- total number of distinct orders, total units sold, and total revenue 
-- (quantity * price) for non-cancelled orders, sorted from highest to lowest revenue.
select c.category_name as Category_Name,
	count(distinct(o.order_id)) as Total_Number_of_Orders,
    sum(oi.quantity) as Total_Units,
    sum(oi.quantity * oi.price_at_purchase) as Total_Revenue
    from categories c 
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY c.category_name
ORDER BY total_revenue DESC;
    
-- Q2 (CASE WHEN Segmentation):
-- Classify every customer into spending tiers based on their total non-cancelled spend:
-- 'VIP' (> 50,000), 'Regular' (10,000 to 50,000), and 'Occasional' (< 10,000).
-- Include customers with 0 orders so marketing sees the full customer base.
select c.customer_id,
	concat(c.first_name,' ' ,c.last_name) as customer_name,
    coalesce(sum(oi.quantity * oi.price_at_purchase), 0) as total_spend,
    case 
		WHEN COALESCE(SUM(oi.quantity * oi.price_at_purchase), 0) > 50000 THEN 'VIP'
        WHEN COALESCE(SUM(oi.quantity * oi.price_at_purchase), 0) >= 10000 THEN 'Regular'
        ELSE 'Occasional'
	end as Customer_tier
    from customers c 
    left join orders o on c.customer_id = o.customer_id and o.order_status != 'cancelled' 
    left join order_items oi on o.order_id = oi.order_id
    group by c.customer_id, customer_name
    order by total_spend desc;

-- Q3 (Subquery - Above Average Spenders):
-- Identify all customers whose total spending is strictly higher than the 
-- average spending across all customers who have placed at least one valid order.
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.quantity * oi.price_at_purchase) AS total_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status != 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(oi.quantity * oi.price_at_purchase) > (
    SELECT AVG(cust_spend)
    FROM (
        SELECT SUM(oi2.quantity * oi2.price_at_purchase) AS cust_spend
        FROM orders o2
        JOIN order_items oi2 ON o2.order_id = oi2.order_id
        WHERE o2.order_status != 'Cancelled'
        GROUP BY o2.customer_id
    ) AS customer_totals
)
ORDER BY total_spend DESC;

-- Q4 (Subquery - Unordered High-Value Products):
-- Find all products priced higher than the overall average product price 
-- that have NEVER been ordered (use a subquery with NOT IN or NOT EXISTS).
select p.product_id,
	   p.product_name,
       p.price
from products p 
where p.price > (select avg(price) from products)
AND p.product_id NOT IN (
      SELECT DISTINCT product_id 
      FROM order_items 
      WHERE product_id IS NOT NULL
  )
ORDER BY p.price DESC;

-- Q5 (CTE + Window Function - Top Product per Category):
-- Using a CTE and DENSE_RANK(), find the #1 best-selling product (by total units sold) 
-- within each category. Display category_name, product_name, and total_units_sold.
WITH product_sales AS (
    SELECT 
        c.category_name,
        p.product_name,
        SUM(oi.quantity) AS total_units_sold,
        DENSE_RANK() OVER (
            PARTITION BY c.category_name 
            ORDER BY SUM(oi.quantity) DESC
        ) AS sales_rank
    FROM categories c
    JOIN products p ON c.category_id = p.category_id
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status != 'Cancelled'
    GROUP BY c.category_name, p.product_name
)
SELECT 
    category_name,
    product_name,
    total_units_sold
FROM product_sales
WHERE sales_rank = 1
ORDER BY total_units_sold DESC;

-- Q6 (CTE + LAG() - Month-over-Month Revenue Growth):
-- Calculate total monthly revenue (formatted as 'YYYY-MM') for completed/non-cancelled 
-- orders, display the previous month's revenue using LAG(), and compute the 
-- Month-over-Month percentage change.
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(oi.quantity * oi.price_at_purchase) AS monthly_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status != 'Cancelled'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT 
    order_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(
        (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY order_month)) 
        / LAG(monthly_revenue) OVER (ORDER BY order_month) * 100, 
        2
    ) AS mom_growth_pct
FROM monthly_sales
ORDER BY order_month;

-- Q7 (Window Function - Running Total of Revenue):
-- Show daily order revenue alongside a cumulative running total of revenue 
-- ordered chronologically by order_date.
WITH daily_sales AS (
    SELECT 
        DATE(o.order_date) AS order_day,
        SUM(oi.quantity * oi.price_at_purchase) AS daily_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status != 'Cancelled'
    GROUP BY DATE(o.order_date)
)
SELECT 
    order_day,
    daily_revenue,
    SUM(daily_revenue) OVER (ORDER BY order_day) AS running_total
FROM daily_sales
ORDER BY order_day;

-- Q8 (Reusable Reporting View):
-- Create a view named 'vw_order_master' that combines order_id, order_date, 
-- order_status, customer_name, payment_method, and calculated order_total.
-- Then write a SELECT query against that view to fetch all 'Delivered' orders.
CREATE OR REPLACE VIEW vw_order_master AS
SELECT 
    o.order_id,
    o.order_date,
    o.order_status,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.payment_method,
    SUM(oi.quantity * oi.price_at_purchase) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN payments p ON o.order_id = p.order_id
GROUP BY 
    o.order_id, 
    o.order_date, 
    o.order_status, 
    c.first_name, 
    c.last_name, 
    p.payment_method;

-- Test the view directly like a normal table:
SELECT * 
FROM vw_order_master
WHERE order_status = 'Delivered'
ORDER BY order_date DESC;