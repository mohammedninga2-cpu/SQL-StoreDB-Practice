EXEC('
CREATE VIEW customer_info AS
SELECT
    customer_id,
    first_name + '' '' + last_name AS FullName,
    email,
    city + '', '' + state AS Location
FROM sales.customers
');
