
-- ARROWSTACK DATA ANALYTICS INTERNSHIP
-- TASK 1: Multi-Table SQL Queries & Cohort Retention Analysis

USE arrowstack_sql;


-- 1. CUSTOMER-WISE REVENUE

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;


-- 2. MONTHLY REVENUE

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY order_month;


-- 3. COHORT RETENTION ANALYSIS

WITH customer_cohorts AS (
    SELECT
        customer_id,
        DATE_FORMAT(MIN(order_date), '%Y-%m-01') AS cohort_month
    FROM orders
    WHERE status = 'Completed'
    GROUP BY customer_id
),
customer_activities AS (
    SELECT DISTINCT
        o.customer_id,
        cc.cohort_month,
        DATE_FORMAT(o.order_date, '%Y-%m-01') AS activity_month,
        TIMESTAMPDIFF(
            MONTH,
            cc.cohort_month,
            DATE_FORMAT(o.order_date, '%Y-%m-01')
        ) AS month_number
    FROM orders o
    JOIN customer_cohorts cc
        ON o.customer_id = cc.customer_id
    WHERE o.status = 'Completed'
)
SELECT
    cohort_month,
    month_number,
    COUNT(DISTINCT customer_id) AS active_customers,
    ROUND(
        COUNT(DISTINCT customer_id) * 100.0 /
        (
            SELECT COUNT(*)
            FROM customer_cohorts cc
            WHERE cc.cohort_month = ca.cohort_month
        ), 2
    ) AS retention_percentage
FROM customer_activities ca
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;


-- 4. PRODUCT CATEGORY-WISE REVENUE

SELECT
    p.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;


-- 5. PAYMENT METHOD ANALYSIS

SELECT
    p.payment_method,
    COUNT(p.payment_id) AS total_payments,
    SUM(p.amount) AS total_amount
FROM payments p
JOIN orders o ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
GROUP BY p.payment_method
ORDER BY total_amount DESC;


-- 6. OVERALL BUSINESS KPIs

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS total_customers,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) /
        COUNT(DISTINCT o.order_id), 2
    ) AS average_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed';
