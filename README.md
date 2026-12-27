# Online Food Delivery Platform — Database Management System

A relational database design and PostgreSQL (Supabase) implementation for an **Online Food Delivery Platform**, built as a group university project for **CMPE343 (Database Management Systems and Programming I)** at **Cyprus International University (Faculty of Engineering)**.

The database models customers, restaurants, menu items, orders, order items, and payments across six normalized tables enforced with primary/foreign keys, `CHECK` constraints, `UNIQUE` rules, `DEFAULT` values, and `GENERATED ALWAYS AS` computed columns.

---

## My Contributions

As the repository owner (**Ahmedsafieldin Ali**), my primary contributions to this project were:
* **Entity-Relationship Diagram (`ERD.png`)**: Designed the conceptual data model, entities, attributes, and cardinalities (`1:M` and `1:0..1` relationships).
* **Database Schema & Constraints (`DDL.sql`)**: Authored all `CREATE TABLE` statements, identity primary keys, referential integrity rules (`ON UPDATE CASCADE`, `ON DELETE RESTRICT/CASCADE`), `CHECK` constraints, and stored generated columns (`total_amount`, `line_total`).
* **Analytical & Reporting SQL Queries (`Queries.sql`)**: Wrote the first 5 core business intelligence queries (Queries 1–5) covering revenue rankings, customer spending analysis, best-selling menu items, monthly revenue trends, and payment breakdowns.

---

## Repository Structure

| File | Description |
| :--- | :--- |
| [`ERD.png`](./ERD.png) | Entity-Relationship Diagram showing all 6 entities, attributes, and relationships. |
| [`DDL.sql`](./DDL.sql) | Schema definition (`CREATE TABLE` statements, identity keys, foreign key actions, and constraints). |
| [`DML.sql`](./DML.sql) | Data manipulation script (`INSERT` sample records, `UPDATE` workflows, and cascading `DELETE` demonstration). |
| [`Queries.sql`](./Queries.sql) | 15 analytical and operational SQL queries covering joins, aggregations, CTEs, subqueries, and window functions. |
| [`screenshots`](./schreenshots) | Execution result screenshots captured from the Supabase SQL Editor. |

---

## Database Schema & ERD

![Entity-Relationship Diagram](./ERD.png)

### Tables Overview

| Table | Description | Key Constraints & Features |
| :--- | :--- | :--- |
| **`customers`** | Stores customer identity and contact details (`customer_id`, `full_name`, `email`, `phone`, `created_at`). | `UNIQUE` `email`; `DEFAULT CURRENT_TIMESTAMP` on `created_at`. |
| **`restaurants`** | Stores restaurant profiles (`restaurant_id`, `restaurant_name`, `cuisine_type`, `city`, `phone`, `average_rating`, `is_open`). | `CHECK (average_rating BETWEEN 0 AND 5)`; defaults to `0` rating and `is_open = TRUE`. |
| **`menu_items`** | Stores restaurant dishes (`item_id`, `restaurant_id`, `item_name`, `category`, `description`, `price`, `is_available`). | `CHECK (price > 0)`; `UNIQUE (restaurant_id, item_name)`; `ON DELETE RESTRICT` from `restaurants`. |
| **`orders`** | Stores customer orders (`order_id`, `customer_id`, `restaurant_id`, `order_date`, `order_status`, `subtotal`, `delivery_fee`, `discount_amount`, `total_amount`). | `GENERATED ALWAYS AS (subtotal + delivery_fee - discount_amount) STORED`; `CHECK` on valid statuses (`Pending`, `Preparing`, `Out for Delivery`, `Delivered`, `Cancelled`) and `discount_amount <= subtotal`. |
| **`order_items`** | Junction table linking orders and menu items (`order_item_id`, `order_id`, `item_id`, `quantity`, `unit_price`, `line_total`). | `GENERATED ALWAYS AS (quantity * unit_price) STORED`; `UNIQUE (order_id, item_id)`; `ON DELETE CASCADE` from `orders`. |
| **`payments`** | Tracks one-to-one payment records per order (`payment_id`, `order_id`, `payment_method`, `payment_status`, `amount`, `paid_at`, `transaction_ref`). | `UNIQUE` `order_id` & `transaction_ref`; `CHECK` on methods (`Cash`, `Card`, `Digital Wallet`) and statuses (`Pending`, `Paid`, `Failed`, `Refunded`); `ON DELETE CASCADE` from `orders`. |


