/*  Q5. (Merchandising asks) What are the top 2 products by revenue within each category in Q1 2026, completed orders only?
Tests: DENSE_RANK with PARTITION BY, top-N per group

*/

WITH product_rev AS (
  -- CHANGED from before: join, filter, calculate and aggregate now happen in ONE step.
  -- Same output as the two-CTE version.
  SELECT p.category,
         p.product_name,
         SUM(oi.quantity) AS units,                      
         SUM(oi.quantity * oi.unit_price) AS revenue     
  FROM order_items oi
  JOIN orders   o ON o.order_id   = oi.order_id
  JOIN products p ON p.product_id = oi.product_id
  WHERE o.status = 'completed'
    AND o.order_date >= '2026-01-01'
    AND o.order_date <  '2026-04-01'
  GROUP BY p.category, p.product_name
),

-- a new cte for ranked. you can't include it above and use the alias revenue. sql won't allow it
-- you can use that alias when you refer to the cte in another cte

ranked as (

    select category,
    product_name,
    units,
    revenue,
    DENSE_RANK() over (PARTITION BY category ORDER BY revenue DESC) as rank
    from product_rev

)

select category,
    product_name,
    units,
    revenue,
    rank from ranked

    where rank <= 2

    order by category, rank;