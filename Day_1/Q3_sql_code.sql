/*
(Ops asks) What is the average order value (AOV) and order count by channel, on completed orders?
Solution: Avoid the join fan-out trap by first calculating the order line total, then aggregating to sum them up and consolidate to one row per order_id. Merge the total to the order table, filter where completed and group by channel and order count.
*/

WITH order_totals AS (
  -- Steps 1 and 2: calculate and aggregate to one row per order
  SELECT order_id,
         SUM(quantity * unit_price) AS order_total
  FROM order_items
  GROUP BY order_id
)
SELECT o.channel,
       COUNT(o.order_id) AS order_count,
       ROUND(AVG(t.order_total), 2) AS aov
-- Step 3: join to orders
FROM orders o
JOIN order_totals t ON t.order_id = o.order_id
-- Step 4: filter
WHERE o.status = 'completed'
-- Step 5: group and aggregate
GROUP BY o.channel
ORDER BY o.channel;