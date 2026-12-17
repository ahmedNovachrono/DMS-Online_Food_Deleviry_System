
INSERT INTO customers (full_name, email, phone) VALUES
    ('John Smith', 'john.smith@mail.com', '+9055510001'),
    ('Emma Stone', 'emma.stone@mail.com', '+9055510002'),
    ('Adam Brown', 'adam.brown@mail.com', '+9055510003'),
    ('Layla Haddad', 'layla.haddad@mail.com', '+9055510004'),
    ('Karim Said', 'karim.said@mail.com', '+9055510005'),
    ('Aisha Noor', 'aisha.noor@mail.com', '+9055510006'),
    ('David White', 'david.white@mail.com', '+9055510007'),
    ('Nina Keller', 'nina.keller@mail.com', '+9055510008'),
    ('Mert Yilmaz', 'mert.yilmaz@mail.com', '+9055510009'),
    ('Chloe Taylor', 'chloe.taylor@mail.com', '+9055510010');


INSERT INTO restaurants (restaurant_name, cuisine_type, city, phone, average_rating, is_open) VALUES
    ('Mediterranean Grill', 'Mediterranean', 'Mersin', '+9032411101', 4.6, TRUE),
    ('Tokyo Noodle Bar', 'Japanese', 'Mersin', '+9032411102', 4.8, TRUE),
    ('Casa Napoli', 'Italian', 'Adana', '+9032211103', 4.4, TRUE),
    ('Spice Route Kitchen', 'Indian', 'Mersin', '+9032411104', 4.2, FALSE);


INSERT INTO menu_items (restaurant_id, item_name, category, description, price, is_available) VALUES
    (1, 'Mixed Grill Platter', 'Mains', 'Chicken, lamb skewers, rice, and grilled vegetables', 280.00, TRUE),
    (1, 'Hummus & Pita', 'Starters', 'Creamy chickpea dip with warm pita bread', 95.00, TRUE),
    (2, 'Tonkotsu Ramen', 'Noodles', 'Rich pork broth, chashu, soft egg, and scallions', 240.00, TRUE),
    (2, 'Crispy Gyoza', 'Appetizers', 'Pan-fried dumplings (6 pcs)', 130.00, TRUE),
    (3, 'Margherita Pizza', 'Pizza', 'San Marzano tomato, fresh mozzarella, and basil', 220.00, TRUE),
    (3, 'Tiramisu', 'Desserts', 'Classic espresso-soaked mascarpone dessert', 110.00, TRUE),
    (4, 'Chicken Tikka Masala', 'Mains', 'Spiced tomato cream curry with basmati rice', 260.00, TRUE),
    (4, 'Garlic Naan', 'Breads', 'Tandoor-baked flatbread with garlic butter', 65.00, FALSE);


INSERT INTO orders (customer_id, restaurant_id, order_status, subtotal, delivery_fee, discount_amount) VALUES
    (1, 1, 'Delivered', 375.00, 25.00, 20.00),
    (1, 2, 'Delivered', 370.00, 30.00, 0.00),
    (2, 1, 'Delivered', 280.00, 25.00, 15.00),
    (2, 3, 'Delivered', 330.00, 35.00, 30.00),
    (3, 2, 'Preparing', 240.00, 30.00, 0.00),
    (4, 3, 'Cancelled', 220.00, 35.00, 0.00);


INSERT INTO order_items (order_id, item_id, quantity, unit_price) VALUES
    (1, 1, 1, 280.00),
    (1, 2, 1, 95.00),
    (2, 3, 1, 240.00),
    (2, 4, 1, 130.00),
    (3, 1, 1, 280.00),
    (4, 5, 1, 220.00),
    (4, 6, 1, 110.00),
    (5, 3, 1, 240.00);


INSERT INTO payments (order_id, payment_method, payment_status, amount, paid_at, transaction_ref) VALUES
    (1, 'Card', 'Paid', 380.00, CURRENT_TIMESTAMP, 'TXN-1001'),
    (2, 'Digital Wallet', 'Paid', 400.00, CURRENT_TIMESTAMP, 'TXN-1002'),
    (3, 'Cash', 'Paid', 290.00, CURRENT_TIMESTAMP, 'TXN-1003'),
    (4, 'Card', 'Paid', 335.00, CURRENT_TIMESTAMP, 'TXN-1004'),
    (5, 'Card', 'Pending', 270.00, NULL, 'TXN-1005'),
    (6, 'Digital Wallet', 'Refunded', 255.00, CURRENT_TIMESTAMP, 'TXN-1006');



UPDATE orders
SET order_status = 'Out for Delivery'
WHERE order_id = 5;


UPDATE payments
SET payment_status = 'Paid',
    paid_at = CURRENT_TIMESTAMP
WHERE order_id = 5;


UPDATE menu_items
SET price = 250.00,
    is_available = TRUE
WHERE item_id = 3;


DELETE FROM orders
WHERE order_id = 6
  AND order_status = 'Cancelled';
