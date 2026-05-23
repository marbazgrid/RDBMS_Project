-- =========================
-- CATEGORIES
-- =========================

INSERT INTO categories(name)
VALUES
('Electronics'),
('Fashion'),
('Sports'),
('Books'),
('Home Appliances');

-- =========================
-- EMPLOYEES
-- =========================

INSERT INTO employees(full_name, department, salary)
VALUES
('John Doe', 'Sales', 50000),
('Alice Smith', 'Sales', 60000),
('Robert Johnson', 'Retail', 55000),
('Emma Wilson', 'Customer Support', 45000);

-- =========================
-- CUSTOMERS
-- =========================

INSERT INTO customers(first_name, last_name, email, age)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', 25),
('Ankit', 'Verma', 'ankit@gmail.com', 30),
('Priya', 'Patel', 'priya@gmail.com', 28),
('Sneha', 'Reddy', 'sneha@gmail.com', 22);

-- =========================
-- LOYALTY ACCOUNTS
-- ONE-TO-ONE RELATIONSHIP
-- =========================

INSERT INTO loyalty_accounts(
    customer_id,
    points,
    membership_level
)
VALUES
(1, 1000, 'Gold'),
(2, 500, 'Silver'),
(3, 1500, 'Platinum'),
(4, 200, 'Bronze');

-- =========================
-- PRODUCTS
-- =========================

INSERT INTO products(
    category_id,
    name,
    price,
    stock_quantity
)
VALUES
(1, 'Laptop', 85000, 10),
(1, 'Smartphone', 45000, 25),
(2, 'Leather Jacket', 3500, 50),
(3, 'Football', 1200, 40),
(4, 'Java Programming Book', 900, 100),
(5, 'Microwave Oven', 12000, 15);

-- =========================
-- ORDERS
-- ONE-TO-MANY RELATIONSHIP
-- =========================

INSERT INTO orders(
    customer_id,
    employee_id,
    total_amount,
    created_at
)
VALUES
(1, 1, 85000, CURRENT_TIMESTAMP),
(2, 2, 45000, CURRENT_TIMESTAMP),
(3, 1, 4700, CURRENT_TIMESTAMP),
(4, 3, 12000, CURRENT_TIMESTAMP);

-- =========================
-- ORDER ITEMS
-- MANY-TO-MANY RELATIONSHIP
-- =========================

INSERT INTO order_items(
    order_id,
    product_id,
    quantity
)
VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(3, 4, 1),
(4, 6, 1);

-- =========================
-- VERIFY DATA
-- =========================

SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM loyalty_accounts;