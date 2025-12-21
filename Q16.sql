EXEC('
ALTER VIEW easy_product_list AS
SELECT
    p.product_name,
    c.category_name,
    p.list_price AS price
FROM production.products p
JOIN production.categories c
    ON p.category_id = c.category_id
');


