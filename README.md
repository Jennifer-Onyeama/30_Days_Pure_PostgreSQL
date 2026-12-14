# Day 1: E-commerce Orders

Practice with joins, aggregation and window functions. Every question is solved twice, in Python (pandas) and PostgreSQL.

## Tables

| Table | One row is | Key |
|---|---|---|
| customers | one customer | customer_id |
| products | one product | product_id |
| orders | one order | order_id (links to customer_id) |
| order_items | one product line in an order | order_id + product_id |

Order statuses: completed, cancelled, returned.
Revenue = quantity * unit_price. Cost = quantity * unit_cost.

## Questions

1. Revenue and gross margin % by category for Q1 2026, completed orders only.
2. Which customers have never completed an order? Show "Unknown" for a missing region.
3. Average order value and order count by channel, completed orders only.
4. Monthly revenue and month-over-month % change.
5. Top 2 products by revenue within each category for Q1 2026.
6. Stretch: days between each customer's 1st and 2nd completed order.

## What each one practices

| Q | Skill |
|---|---|
| 1 | Multi-table join, filtering, half-open date range |
| 2 | LEFT JOIN anti-join, NULL handling |
| 3 | Aggregating to the right grain before averaging |
| 4 | DATE_TRUNC, LAG / shift |
| 5 | DENSE_RANK with PARTITION BY, top N per group |
| 6 | ROW_NUMBER, LAG, date subtraction |

## Traps

- Q2: the status condition goes in the ON clause, not WHERE. In WHERE it returns nothing. Without it, Dev (cancelled order only) is wrongly dropped.
- Q3: averaging joined line items gives average line value, not average order value.
- Q4: April only has one order, so its -71% is a partial month, not a real drop.
- Q5: forget DESC / ascending=False and you get the bottom 2, with no error.
- Window results can't be filtered in the same SELECT. Wrap them in a CTE or subquery.
