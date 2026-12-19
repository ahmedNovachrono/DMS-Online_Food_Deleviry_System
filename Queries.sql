-- QUERY 1: Top 5 Restaurants by Revenue

SELECT
    r.restaurant_name,
    r.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_revenue
FROM restaurants r
JOIN orders o
    ON r.restaurant_id = o.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.city
ORDER BY total_revenue DESC
LIMIT 5;


-- QUERY 2: Customer Spending Analysis

SELECT
    c.customer_id,
    UPPER(c.full_name) AS customer_name,
    LOWER(c.email) AS customer_email,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    ROUND(AVG(o.total_amount), 2) AS average_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY
    c.customer_id,
    c.full_name,
    c.email
HAVING COUNT(o.order_id) >= 2
ORDER BY total_spent DESC;


-- QUERY 3: Best-Selling Food Items

SELECT
    m.item_name,
    m.category,
    r.restaurant_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.line_total) AS total_sales
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN menu_items m
    ON oi.item_id = m.item_id
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
WHERE
    o.order_status = 'Delivered'
    AND m.restaurant_id = o.restaurant_id
GROUP BY
    m.item_id,
    m.item_name,
    m.category,
    r.restaurant_name
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- QUERY 4: Monthly Revenue Analysis

SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS monthly_revenue,
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    sales_year,
    sales_month;


-- QUERY 5: Payment Analysis by Restaurant

SELECT
    r.restaurant_name,
    p.payment_method,
    p.payment_status,
    COUNT(p.payment_id) AS total_transactions,
    SUM(p.amount) AS total_amount,
    ROUND(AVG(p.amount), 2) AS average_payment
FROM payments p
JOIN orders o
    ON p.order_id = o.order_id
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    p.payment_method,
    p.payment_status
ORDER BY
    r.restaurant_name,
    total_amount DESC;


--Query 6: Order Details
SELECT o.order_id, o.order_status, r.restaurant_name, c.full_name, o.total_amount FROM Orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
JOIN customers AS c ON c.customer_id = o.customer_id


--Query 7: Detailed Order Items
SELECT oi.quantity, oi.unit_price, oi.line_total, i.item_name, i.description, i.is_available, o.discount_amount, r.restaurant_name FROM order_items AS oi
JOIN menu_items AS i ON i.item_id = oi.item_id
JOIN orders AS o ON o.order_id = oi.order_id 
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id 


--Query 8: Payments by Restaurant
SELECT * FROM payments WHERE order_id IN ( SELECT order_id FROM order_items WHERE item_id IN (
SELECT m.item_id FROM menu_items AS m JOIN restaurants AS r ON m.restaurant_id = r.restaurant_id WHERE r.restaurant_name = 'Mediterranean Grill'));


-- QUERY 9: Restaurant Performance Including Zero-Order Restaurants
SELECT
    r.restaurant_id,
    r.restaurant_name,
    r.city,
    r.average_rating,
    r.is_open,
    COUNT(o.order_id) AS delivered_orders,
    COALESCE(SUM(o.total_amount), 0) AS total_revenue
FROM restaurants r
LEFT JOIN orders o
    ON r.restaurant_id = o.restaurant_id
    AND o.order_status = 'Delivered'
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.city,
    r.average_rating,
    r.is_open
ORDER BY total_revenue DESC;



-- QUERY 10: Menu Items That Have Never Been Ordered
SELECT
    m.item_id,
    m.item_name,
    m.category,
    m.price,
    r.restaurant_name
FROM menu_items m
JOIN restaurants r
    ON m.restaurant_id = r.restaurant_id
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.item_id = m.item_id
)
ORDER BY r.restaurant_name, m.item_name;


-- QUERY 11: Orders with Unpaid or Missing Payments
SELECT
    o.order_id,
    c.full_name AS customer_name,
    o.order_status,
    o.total_amount,
    COALESCE(p.payment_status, 'No Payment Record') AS payment_status,
    p.payment_method
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status IS NULL
   OR p.payment_status <> 'Paid'
ORDER BY o.order_id;


-- QUERY 12: Discount Usage & Impact Analysis
SELECT
    CASE
        WHEN discount_amount > 0 THEN 'Discounted Order'
        ELSE 'Full Price Order'
    END AS pricing_type,
    COUNT(order_id) AS order_count,
    ROUND(AVG(subtotal), 2) AS avg_subtotal,
    ROUND(AVG(discount_amount), 2) AS avg_discount,
    ROUND(AVG(total_amount), 2) AS avg_final_total
FROM orders
WHERE order_status <> 'Cancelled'
GROUP BY pricing_type
ORDER BY avg_final_total DESC;


-- QUERY 13: Popular Cuisine Types by City
SELECT
    r.city,
    r.cuisine_type,
    COUNT(o.order_id) AS total_delivered_orders,
    SUM(o.total_amount) AS total_revenue
FROM restaurants r
JOIN orders o
    ON r.restaurant_id = o.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY
    r.city,
    r.cuisine_type
HAVING COUNT(o.order_id) >= 1
ORDER BY r.city, total_revenue DESC;


-- QUERY 14: Most Expensive Menu Item per Restaurant
WITH RankedMenu AS (
    SELECT
        r.restaurant_name,
        m.item_name,
        m.category,
        m.price,
        RANK() OVER (
            PARTITION BY m.restaurant_id
            ORDER BY m.price DESC
        ) AS price_rank
    FROM menu_items m
    JOIN restaurants r
        ON m.restaurant_id = r.restaurant_id
)
SELECT
    restaurant_name,
    item_name,
    category,
    price
FROM RankedMenu
WHERE price_rank = 1
ORDER BY price DESC;


-- QUERY 15: Customers with No Orders
SELECT
    c.customer_id,
    c.full_name,
    c.email,
    c.phone,
    c.created_at
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;
