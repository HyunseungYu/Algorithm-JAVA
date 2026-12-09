SELECT DISTINCT
    p.product_id,
    COALESCE(p2.new_price, 10) as price
FROM Products p
LEFT JOIN (
    SELECT
        *
    FROM (
        SELECT 
            product_id,
            new_price,
            ROW_NUMBER() OVER(PARTITION BY product_id ORDER BY change_date DESC) as row_num
        FROM Products
        WHERE change_date < '2019-08-17'
    )
    WHERE row_num = 1
) p2 ON p.product_id = p2.product_id