-- 06_retention_analysis.sql
-- Customer retention and repeat-purchase analysis

WITH customer_orders AS (
    SELECT
        customer_unique_id,
        MIN(order_purchase_timestamp) AS first_order_date,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(payment_value) AS total_revenue
    FROM orders
    GROUP BY customer_unique_id
),

customer_cohorts AS (
    SELECT
        customer_unique_id,
        first_order_date,
        total_orders,
        total_revenue,
        DATE_TRUNC('month', first_order_date) AS cohort_month
    FROM customer_orders
),

monthly_activity AS (
    SELECT
        o.customer_unique_id,
        DATE_TRUNC('month', o.order_purchase_timestamp) AS activity_month
    FROM orders o
    GROUP BY
        o.customer_unique_id,
        DATE_TRUNC('month', o.order_purchase_timestamp)
),

cohort_activity AS (
    SELECT
        c.cohort_month,
        m.activity_month,
        COUNT(DISTINCT m.customer_unique_id) AS active_customers
    FROM customer_cohorts c
    JOIN monthly_activity m
        ON c.customer_unique_id = m.customer_unique_id
    GROUP BY
        c.cohort_month,
        m.activity_month
),

cohort_size AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT customer_unique_id) AS cohort_customers
    FROM customer_cohorts
    GROUP BY cohort_month
)

SELECT
    ca.cohort_month,
    ca.activity_month,
    cs.cohort_customers,
    ca.active_customers,
    ROUND(
        100.0 * ca.active_customers / cs.cohort_customers,
        2
    ) AS retention_rate
FROM cohort_activity ca
JOIN cohort_size cs
    ON ca.cohort_month = cs.cohort_month
ORDER BY
    ca.cohort_month,
    ca.activity_month;