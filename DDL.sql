

CREATE TABLE customers (
    customer_id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name        VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    phone            VARCHAR(25),
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE restaurants (
    restaurant_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    restaurant_name  VARCHAR(120) NOT NULL,
    cuisine_type     VARCHAR(60) NOT NULL,
    city             VARCHAR(80) NOT NULL,
    phone            VARCHAR(25),
    average_rating   NUMERIC(2,1) NOT NULL DEFAULT 0
                     CHECK (average_rating BETWEEN 0 AND 5),
    is_open          BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE menu_items (
    item_id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    restaurant_id    INTEGER NOT NULL REFERENCES restaurants(restaurant_id)
                     ON UPDATE CASCADE ON DELETE RESTRICT,
    item_name        VARCHAR(120) NOT NULL,
    category         VARCHAR(50) NOT NULL,
    description      TEXT,
    price            NUMERIC(10,2) NOT NULL CHECK (price > 0),
    is_available     BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (restaurant_id, item_name)
);

CREATE TABLE orders (
    order_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id      INTEGER NOT NULL REFERENCES customers(customer_id)
                     ON UPDATE CASCADE ON DELETE RESTRICT,
    restaurant_id    INTEGER NOT NULL REFERENCES restaurants(restaurant_id)
                     ON UPDATE CASCADE ON DELETE RESTRICT,
    order_date       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status     VARCHAR(20) NOT NULL DEFAULT 'Pending'
                     CHECK (order_status IN
                       ('Pending', 'Preparing', 'Out for Delivery', 'Delivered', 'Cancelled')),
    subtotal         NUMERIC(10,2) NOT NULL CHECK (subtotal >= 0),
    delivery_fee     NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (delivery_fee >= 0),
    discount_amount  NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (discount_amount >= 0),
    total_amount     NUMERIC(10,2) GENERATED ALWAYS AS
                     (subtotal + delivery_fee - discount_amount) STORED,
    CHECK (discount_amount <= subtotal)
);

CREATE TABLE order_items (
    order_item_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id         INTEGER NOT NULL REFERENCES orders(order_id)
                     ON UPDATE CASCADE ON DELETE CASCADE,
    item_id          INTEGER NOT NULL REFERENCES menu_items(item_id)
                     ON UPDATE CASCADE ON DELETE RESTRICT,
    quantity         INTEGER NOT NULL CHECK (quantity > 0),
    unit_price       NUMERIC(10,2) NOT NULL CHECK (unit_price > 0),
    line_total       NUMERIC(12,2) GENERATED ALWAYS AS
                     (quantity * unit_price) STORED,
    UNIQUE (order_id, item_id)
);

CREATE TABLE payments (
    payment_id       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id         INTEGER NOT NULL UNIQUE REFERENCES orders(order_id)
                     ON UPDATE CASCADE ON DELETE CASCADE,
    payment_method   VARCHAR(30) NOT NULL
                     CHECK (payment_method IN ('Cash', 'Card', 'Digital Wallet')),
    payment_status   VARCHAR(20) NOT NULL DEFAULT 'Pending'
                     CHECK (payment_status IN ('Pending', 'Paid', 'Failed', 'Refunded')),
    amount           NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    paid_at          TIMESTAMP,
    transaction_ref  VARCHAR(80) UNIQUE
);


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


