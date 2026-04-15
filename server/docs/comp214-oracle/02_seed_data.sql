SET DEFINE OFF;

-- Lookup tables (5+ records each).
INSERT INTO roles_lkp (role_id, role_name) VALUES (seq_role.NEXTVAL, 'ADMIN');
INSERT INTO roles_lkp (role_id, role_name) VALUES (seq_role.NEXTVAL, 'CUSTOMER');
INSERT INTO roles_lkp (role_id, role_name) VALUES (seq_role.NEXTVAL, 'SUPPORT');
INSERT INTO roles_lkp (role_id, role_name) VALUES (seq_role.NEXTVAL, 'WAREHOUSE');
INSERT INTO roles_lkp (role_id, role_name) VALUES (seq_role.NEXTVAL, 'MANAGER');

INSERT INTO product_categories (category_id, category_name) VALUES (seq_category.NEXTVAL, 'Soccer');
INSERT INTO product_categories (category_id, category_name) VALUES (seq_category.NEXTVAL, 'Basketball');
INSERT INTO product_categories (category_id, category_name) VALUES (seq_category.NEXTVAL, 'Tennis');
INSERT INTO product_categories (category_id, category_name) VALUES (seq_category.NEXTVAL, 'Fitness');
INSERT INTO product_categories (category_id, category_name) VALUES (seq_category.NEXTVAL, 'Accessories');

INSERT INTO order_status_lkp (status_id, status_name) VALUES (seq_status.NEXTVAL, 'PENDING');
INSERT INTO order_status_lkp (status_id, status_name) VALUES (seq_status.NEXTVAL, 'PAID');
INSERT INTO order_status_lkp (status_id, status_name) VALUES (seq_status.NEXTVAL, 'SHIPPED');
INSERT INTO order_status_lkp (status_id, status_name) VALUES (seq_status.NEXTVAL, 'DELIVERED');
INSERT INTO order_status_lkp (status_id, status_name) VALUES (seq_status.NEXTVAL, 'CANCELLED');

INSERT INTO payment_methods_lkp (payment_method_id, method_name) VALUES (seq_payment_method.NEXTVAL, 'CARD');
INSERT INTO payment_methods_lkp (payment_method_id, method_name) VALUES (seq_payment_method.NEXTVAL, 'PAYPAL');
INSERT INTO payment_methods_lkp (payment_method_id, method_name) VALUES (seq_payment_method.NEXTVAL, 'APPLE_PAY');
INSERT INTO payment_methods_lkp (payment_method_id, method_name) VALUES (seq_payment_method.NEXTVAL, 'GOOGLE_PAY');
INSERT INTO payment_methods_lkp (payment_method_id, method_name) VALUES (seq_payment_method.NEXTVAL, 'CASH_ON_DELIVERY');

-- Data tables (10+ records).
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'ADMIN'), 'Ava Smith', 'ava@htksa.com', '6471111111', 'Toronto');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'CUSTOMER'), 'Liam Johnson', 'liam@htksa.com', '6471111112', 'Mississauga');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'CUSTOMER'), 'Olivia Brown', 'olivia@htksa.com', '6471111113', 'Brampton');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'CUSTOMER'), 'Noah Garcia', 'noah@htksa.com', '6471111114', 'Markham');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'SUPPORT'), 'Emma Miller', 'emma@htksa.com', '6471111115', 'Vaughan');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'CUSTOMER'), 'James Wilson', 'james@htksa.com', '6471111116', 'Ajax');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'CUSTOMER'), 'Sophia Taylor', 'sophia@htksa.com', '6471111117', 'Pickering');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'WAREHOUSE'), 'Lucas Anderson', 'lucas@htksa.com', '6471111118', 'Toronto');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'CUSTOMER'), 'Mia Thomas', 'mia@htksa.com', '6471111119', 'North York');
INSERT INTO app_users (role_id, full_name, email, phone, city)
VALUES ((SELECT role_id FROM roles_lkp WHERE role_name = 'MANAGER'), 'Ethan White', 'ethan@htksa.com', '6471111120', 'Etobicoke');

INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Soccer'), 'Pro Match Ball', 'FIFA grade soccer ball', 64.99, 25, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Soccer'), 'Goalkeeper Gloves', 'Grip gloves for all weather', 42.50, 18, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Basketball'), 'Indoor Ball', 'Official size indoor basketball', 59.99, 22, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Basketball'), 'Training Jersey', 'Breathable training jersey', 34.99, 40, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Tennis'), 'Racket Pro 300', 'Lightweight graphite racket', 149.00, 12, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Tennis'), 'Tennis Ball Pack', 'Pack of 6 balls', 12.99, 60, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Fitness'), 'Resistance Band Set', '5-level resistance bands', 29.99, 35, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Fitness'), 'Yoga Mat', 'Non-slip yoga mat', 24.99, 45, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Accessories'), 'Sports Bottle', 'Insulated steel bottle', 19.99, 50, NULL);
INSERT INTO products (category_id, product_name, description, unit_price, stock_qty, sku)
VALUES ((SELECT category_id FROM product_categories WHERE category_name = 'Accessories'), 'Gym Bag', '40L water resistant bag', 54.00, 20, NULL);

-- Sequence use in update statements (rubric requirement).
UPDATE products
SET sku = 'SKU-' || TO_CHAR(seq_sku.NEXTVAL)
WHERE sku IS NULL;

INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'liam@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'PENDING'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'CARD')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'olivia@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'PAID'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'PAYPAL')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'noah@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'SHIPPED'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'CARD')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'james@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'DELIVERED'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'APPLE_PAY')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'sophia@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'PENDING'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'GOOGLE_PAY')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'mia@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'PENDING'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'CARD')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'liam@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'PAID'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'CARD')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'olivia@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'DELIVERED'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'PAYPAL')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'noah@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'PENDING'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'CASH_ON_DELIVERY')
);
INSERT INTO customer_orders (user_id, status_id, payment_method_id)
VALUES (
    (SELECT user_id FROM app_users WHERE email = 'mia@htksa.com'),
    (SELECT status_id FROM order_status_lkp WHERE status_name = 'SHIPPED'),
    (SELECT payment_method_id FROM payment_methods_lkp WHERE method_name = 'CARD')
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Pro Match Ball'
WHERE u.email = 'liam@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 2, p.unit_price, p.unit_price * 2
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Goalkeeper Gloves'
WHERE u.email = 'liam@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Racket Pro 300'
WHERE u.email = 'olivia@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 3, p.unit_price, p.unit_price * 3
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Tennis Ball Pack'
WHERE u.email = 'olivia@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Indoor Ball'
WHERE u.email = 'noah@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 2, p.unit_price, p.unit_price * 2
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Sports Bottle'
WHERE u.email = 'noah@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Yoga Mat'
WHERE u.email = 'james@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Resistance Band Set'
WHERE u.email = 'sophia@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Gym Bag'
WHERE u.email = 'mia@htksa.com'
  AND ROWNUM = 1;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 2, p.unit_price, p.unit_price * 2
FROM customer_orders o
JOIN app_users u ON u.user_id = o.user_id
JOIN products p ON p.product_name = 'Training Jersey'
WHERE u.email = 'mia@htksa.com'
  AND ROWNUM = 1;

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 5, 'Excellent quality and durable.'
FROM app_users u JOIN products p ON p.product_name = 'Pro Match Ball'
WHERE u.email = 'liam@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 4, 'Good value for training.'
FROM app_users u JOIN products p ON p.product_name = 'Goalkeeper Gloves'
WHERE u.email = 'olivia@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 5, 'Great grip and comfort.'
FROM app_users u JOIN products p ON p.product_name = 'Indoor Ball'
WHERE u.email = 'noah@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 3, 'Average quality for the price.'
FROM app_users u JOIN products p ON p.product_name = 'Training Jersey'
WHERE u.email = 'james@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 4, 'Nice finish and easy to carry.'
FROM app_users u JOIN products p ON p.product_name = 'Gym Bag'
WHERE u.email = 'sophia@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 5, 'Perfect for everyday workouts.'
FROM app_users u JOIN products p ON p.product_name = 'Resistance Band Set'
WHERE u.email = 'mia@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 4, 'Solid product and quick delivery.'
FROM app_users u JOIN products p ON p.product_name = 'Sports Bottle'
WHERE u.email = 'liam@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 5, 'Excellent racket balance.'
FROM app_users u JOIN products p ON p.product_name = 'Racket Pro 300'
WHERE u.email = 'olivia@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 4, 'Useful starter pack.'
FROM app_users u JOIN products p ON p.product_name = 'Tennis Ball Pack'
WHERE u.email = 'noah@htksa.com';

INSERT INTO product_reviews (user_id, product_id, rating, review_text)
SELECT u.user_id, p.product_id, 5, 'Comfortable and durable mat.'
FROM app_users u JOIN products p ON p.product_name = 'Yoga Mat'
WHERE u.email = 'james@htksa.com';

COMMIT;
