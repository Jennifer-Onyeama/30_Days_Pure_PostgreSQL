/*
(Finance asks) For Q1 2026 (Jan–Mar), what was revenue and gross margin % by product category, on completed orders only?
Solution: 
This problem is solved by joining three tables, creating columns to calculate revenue 
and cost, filtering where order are completed and dates are after Jan 1 and before apr 1, grouping by category, 
sorting category in descending order by revenue.
*/


with lines as (
select p.category,
	   p.product_id,
	   oi.quantity,

	   oi.quantity * oi.unit_price as revenue,
	   oi.quantity * p.unit_cost as cost

from order_items oi

join orders o on o.order_id = oi.order_id
join products p on p.product_id = oi.product_id

where o.status = 'completed'
and o.order_date >= '2026-01-01' 
and o.order_date < '2026-04-01'
)

select 
category,
		sum(revenue) as total_revenue,
		sum(cost) as total_cost,
		round((sum(revenue) - sum(cost)) / sum(revenue) * 100, 1 ) as gross_margin_pct

from lines

group by category

order by total_revenue desc;
--okay
		