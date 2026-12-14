/* Question 2.
(Marketing asks) Which customers have never completed an order? Show the region, and show "Unknown" where it's missing.
Solution: This problem is solved by filtering out completed orders, joining to the customer table to get customer id, filling empty region cells with unknown and sorting values.




#trick: always listen or read critically. never ordered and never completed an order are two different things
the on condition on the left join is critical to the entire thing. 
Dev ordered, but never completed an order. Ivan and Jo never ordered.

If you do an inner join, it returns nothing because in the Orders o table, Ivan and Jo have no entries
a left join will include only IVAN and Jo 'where o.order_id is null', but it excludes Dev
who DOES have an order_id, but order_status says canceled.

note, is null anti-join only works with left joins

if you left join where o.status = completed, dev's customer_id comes through 
but his order_id and all the o columns come as 'NULL', because he fails the completed requirement

 
 */

SELECT c.customer_id,
    c.name,
    o.status,
    o.order_id,
    coalesce(c.region, 'Unknown') AS region
FROM customers c
    left JOIN orders o ON o.customer_id = c.customer_id
    and o.status = 'completed'
   
WHERE o.order_id IS NULL

ORDER BY c.customer_id;

