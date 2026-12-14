
/*
# Q4. (Exec asks) Show monthly revenue for completed orders and the month-over-month % change.

calculate the order_totals, filter by completed, extract the month from order date, group revenue by month, use shift() to find previous month revenue, then calculate percentage.

*/


WITH order_totals AS (
    SELECT order_id,
        sum(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
),
monthly AS (
    SELECT date_trunc('month', o.order_date)::date AS month,
        sum(t.order_total) AS revenue
    FROM orders o
        JOIN order_totals t ON t.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY month
),
with_prev AS (
    SELECT month,
        revenue,
        lag(revenue) over (
            ORDER BY MONTH
        ) AS prev_revenue
    FROM monthly
)
SELECT month,
    revenue,
    prev_revenue,
    round((revenue - prev_revenue) / prev_revenue * 100, 1) AS mom_pct
    from with_prev
ORDER BY month;