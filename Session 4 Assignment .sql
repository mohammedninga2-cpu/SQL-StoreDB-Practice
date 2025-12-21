USE StoreDB;
GO

/* =====================================================
   1️⃣ Count the total number of products in the database
   ===================================================== */
SELECT COUNT(*) AS TotalProducts
FROM production.products;


/* =====================================================
   2️⃣ Find the average, minimum, and maximum price of all products
   ===================================================== */
SELECT
    AVG(list_price) AS AveragePrice,
    MIN(list_price) AS MinPrice,
    MAX(list_price) AS MaxPrice
FROM production.products;


/* =====================================================
   3️⃣ Count how many products are in each category
   ===================================================== */
SELECT 
    c.category_name,
    COUNT(p.product_id) AS ProductCount
FROM production.categories c
LEFT JOIN production.products p
    ON c.category_id = p.category_id
GROUP BY c.category_name
ORDER BY ProductCount DESC;


/* =====================================================
   4️⃣ Find the total number of orders for each store
   ===================================================== */
SELECT 
    s.store_name,
    COUNT(o.order_id) AS TotalOrders
FROM sales.stores s
LEFT JOIN sales.orders o
    ON s.store_id = o.store_id
GROUP BY s.store_name;


/* =====================================================
   5️⃣ Show customer first names in UPPERCASE 
       and last names in lowercase (first 10 customers)
   ===================================================== */
SELECT TOP 10
    UPPER(first_name) AS FirstName,
    LOWER(last_name) AS LastName
FROM sales.customers
ORDER BY customer_id;


/* =====================================================
   6️⃣ Get the length of each product name (first 10 products)
   ===================================================== */
SELECT TOP 10
    product_name,
    LEN(product_name) AS NameLength
FROM production.products
ORDER BY product_id;


/* =====================================================
   7️⃣ Show only the area code (first 3 digits)
       for customers from 1 to 15
   ===================================================== */
SELECT
    customer_id,
    LEFT(phone, 3) AS AreaCode
FROM sales.customers
WHERE customer_id BETWEEN 1 AND 15;


/* =====================================================
   8️⃣ Show current date and extract year & month
       from order dates (orders 1–10)
   ===================================================== */
SELECT
    order_id,
    GETDATE() AS CurrentDate,
    YEAR(order_date) AS OrderYear,
    MONTH(order_date) AS OrderMonth
FROM sales.orders
WHERE order_id BETWEEN 1 AND 10;


/* =====================================================
   9️⃣ Join products with their categories (first 10 products)
   ===================================================== */
SELECT TOP 10
    p.product_name,
    c.category_name
FROM production.products p
JOIN production.categories c
    ON p.category_id = c.category_id
ORDER BY p.product_id;


/* =====================================================
   🔟 Join customers with their orders (first 10 orders)
   ===================================================== */
SELECT TOP 10
    c.first_name + ' ' + c.last_name AS CustomerName,
    o.order_date
FROM sales.orders o
JOIN sales.customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;


/* =====================================================
   1️⃣1️⃣ Show all products with brand names
        (show 'No Brand' if brand is NULL)
   ===================================================== */
SELECT
    p.product_name,
    ISNULL(b.brand_name, 'No Brand') AS BrandName
FROM production.products p
LEFT JOIN production.brands b
    ON p.brand_id = b.brand_id;


/* =====================================================
   1️⃣2️⃣ Find products that cost more than the average price
   ===================================================== */
SELECT
    product_name,
    list_price
FROM production.products
WHERE list_price > (
    SELECT AVG(list_price)
    FROM production.products
);


/* =====================================================
   1️⃣3️⃣ Find customers who have placed at least one order
        (using subquery with IN)
   ===================================================== */
SELECT
    customer_id,
    first_name + ' ' + last_name AS CustomerName
FROM sales.customers
WHERE customer_id IN (
    SELECT DISTINCT customer_id
    FROM sales.orders
);


/* =====================================================
   1️⃣4️⃣ For each customer, show total number of orders
        (subquery in SELECT)
   ===================================================== */
SELECT
    c.customer_id,
    c.first_name + ' ' + c.last_name AS CustomerName,
    (
        SELECT COUNT(*)
        FROM sales.orders o
        WHERE o.customer_id = c.customer_id
    ) AS TotalOrders
FROM sales.customers c;


/* =====================================================
   1️⃣5️⃣ Select products from easy_product_list
        where price > 100
   ===================================================== */
SELECT *
FROM easy_product_list
WHERE price > 100;


/* =====================================================
   1️⃣6️⃣ Find customers from California using customer_info view
   ===================================================== */
SELECT *
FROM customer_info
WHERE Location LIKE '%California%'
   OR Location LIKE '%, CA';


/* =====================================================
   1️⃣7️⃣ Find products priced between $50 and $200
   ===================================================== */
SELECT
    product_name,
    list_price
FROM production.products
WHERE list_price BETWEEN 50 AND 200
ORDER BY list_price ASC;


/* =====================================================
   1️⃣8️⃣ Count how many customers live in each state
   ===================================================== */
SELECT
    state,
    COUNT(*) AS CustomerCount
FROM sales.customers
GROUP BY state
ORDER BY CustomerCount DESC;


/* =====================================================
   1️⃣9️⃣ Find the most expensive product in each category
   ===================================================== */
SELECT
    c.category_name,
    p.product_name,
    p.list_price
FROM production.products p
JOIN production.categories c
    ON p.category_id = c.category_id
WHERE p.list_price = (
    SELECT MAX(p2.list_price)
    FROM production.products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY c.category_name;


/* =====================================================
   2️⃣0️⃣ Show all stores with their cities
        and total number of orders
   ===================================================== */
SELECT
    s.store_name,
    s.city,
    COUNT(o.order_id) AS OrderCount
FROM sales.stores s
LEFT JOIN sales.orders o
    ON s.store_id = o.store_id
GROUP BY s.store_name, s.city
ORDER BY OrderCount DESC;
