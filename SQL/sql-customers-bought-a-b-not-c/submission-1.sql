SELECT c.*
FROM customers c
WHERE c.customer_id IN (
    SELECT customer_id FROM orders WHERE product_name = 'A'
    INTERSECT
    SELECT customer_id FROM orders WHERE product_name = 'B'
    EXCEPT
    SELECT customer_id FROM orders WHERE product_name = 'C'
) order by c.customer_name;