-- 1. CUSTOMERS
INSERT INTO customers
(customer_id, full_name, email, phone)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'Ahmed Ali', 'ahmed@gmail.com', '0551111111'),
(2, 'Sara Mohamed', 'sara@gmail.com', '0552222222'),
(3, 'John Smith', 'john@gmail.com', '0553333333'),
(4, 'Fatima Hassan', 'fatima@gmail.com', '0554444444');

-- 2. RESTAURANTS
INSERT INTO restaurants
(restaurant_id, restaurant_name, cuisine_type, city, phone, average_rating, is_open)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'Pizza House', 'Italian', 'Nicosia', '0392222222', 4.5, TRUE),
(2, 'Sushi World', 'Japanese', 'Kyrenia', '0393333333', 4.8, TRUE),
(3, 'Taco Corner', 'Mexican', 'Famagusta', '0394444444', 4.2, TRUE);

-- 3. MENU ITEMS
INSERT INTO menu_items
(item_id, restaurant_id, item_name, category, description, price, is_available)
OVERRIDING SYSTEM VALUE
VALUES
(1, 1, 'Margherita Pizza', 'Pizza', 'Classic cheese pizza', 12.00, TRUE),
(2, 1, 'Beef Burger', 'Burger', 'Beef burger with cheese', 10.00, TRUE),
(3, 2, 'Salmon Sushi', 'Sushi', 'Fresh salmon sushi', 15.00, TRUE),
(4, 2, 'Chicken Ramen', 'Noodles', 'Japanese chicken ramen', 13.00, TRUE),
(5, 3, 'Beef Tacos', 'Tacos', 'Mexican beef tacos', 9.00, TRUE),
(6, 3, 'Fresh Salad', 'Salad', 'Healthy vegetable salad', 8.00, TRUE);

-- 4. ORDERS
INSERT INTO orders
(order_id, customer_id, restaurant_id, order_date,
 order_status, subtotal, delivery_fee, discount_amount)
OVERRIDING SYSTEM VALUE
VALUES
(1, 1, 1, '2026-11-01 12:00:00', 'Delivered', 22.00, 3.00, 0.00),
(2, 2, 1, '2026-11-03 13:00:00', 'Delivered', 24.00, 3.00, 2.00),
(3, 1, 2, '2026-11-05 14:00:00', 'Delivered', 30.00, 4.00, 0.00),
(4, 3, 2, '2026-11-07 15:00:00', 'Preparing', 13.00, 4.00, 0.00),
(5, 4, 3, '2026-11-09 16:00:00', 'Delivered', 18.00, 2.00, 1.00),
(6, 2, 3, '2026-11-10 17:00:00', 'Cancelled', 8.00, 2.00, 0.00),
(7, 3, 1, '2026-12-02 12:00:00', 'Delivered', 10.00, 3.00, 0.00),
(8, 4, 2, '2026-12-05 18:00:00', 'Delivered', 28.00, 4.00, 0.00);

-- 5. ORDER ITEMS
INSERT INTO order_items
(order_item_id, order_id, item_id, quantity, unit_price)
OVERRIDING SYSTEM VALUE
VALUES
(1, 1, 1, 1, 12.00),
(2, 1, 2, 1, 10.00),
(3, 2, 1, 2, 12.00),
(4, 3, 3, 2, 15.00),
(5, 4, 4, 1, 13.00),
(6, 5, 5, 2, 9.00),
(7, 6, 6, 1, 8.00),
(8, 7, 2, 1, 10.00),
(9, 8, 3, 1, 15.00),
(10, 8, 4, 1, 13.00);

-- 6. PAYMENTS
INSERT INTO payments
(payment_id, order_id, payment_method, payment_status,
 amount, paid_at, transaction_ref)
OVERRIDING SYSTEM VALUE
VALUES
(1, 1, 'Card', 'Paid', 25.00, '2026-11-01 12:30:00', 'TXN001'),
(2, 2, 'Cash', 'Paid', 25.00, '2026-11-03 13:30:00', 'TXN002'),
(3, 3, 'Digital Wallet', 'Paid', 34.00, '2026-11-05 14:30:00', 'TXN003'),
(4, 4, 'Card', 'Pending', 17.00, NULL, NULL),
(5, 5, 'Cash', 'Paid', 19.00, '2026-11-09 16:30:00', 'TXN005'),
(6, 6, 'Card', 'Failed', 10.00, NULL, 'TXN006'),
(7, 7, 'Digital Wallet', 'Paid', 13.00, '2026-12-02 12:30:00', 'TXN007'),
(8, 8, 'Card', 'Paid', 32.00, '2026-12-05 18:30:00', 'TXN008');


SELECT setval(
    pg_get_serial_sequence('customers', 'customer_id'),
    (SELECT MAX(customer_id) FROM customers)
);

SELECT setval(
    pg_get_serial_sequence('restaurants', 'restaurant_id'),
    (SELECT MAX(restaurant_id) FROM restaurants)
);

SELECT setval(
    pg_get_serial_sequence('menu_items', 'item_id'),
    (SELECT MAX(item_id) FROM menu_items)
);

SELECT setval(
    pg_get_serial_sequence('orders', 'order_id'),
    (SELECT MAX(order_id) FROM orders)
);

SELECT setval(
    pg_get_serial_sequence('order_items', 'order_item_id'),
    (SELECT MAX(order_item_id) FROM order_items)
);

SELECT setval(
    pg_get_serial_sequence('payments', 'payment_id'),
    (SELECT MAX(payment_id) FROM payments)
);
