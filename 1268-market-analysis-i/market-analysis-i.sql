
select
    u.user_id as buyer_id,
    TO_CHAR(u.join_date, 'yyyy-mm-dd') as join_date,
    COALESCE(order_in_2019.order_count_in_2019, 0) as orders_in_2019
from Users u
left join (
SELECT 
    o.buyer_id,
    COUNT(*) AS order_count_in_2019
FROM Orders o
WHERE EXTRACT(YEAR FROM o.order_date) = '2019'
GROUP BY o.buyer_id
) order_in_2019 ON u.user_id = order_in_2019.buyer_id