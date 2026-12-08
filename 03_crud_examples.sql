-- Run statements individually and inspect their output.
-- CREATE
INSERT INTO customers (customer_name, email, phone, city)
VALUES ('Kavya Das', 'kavya.das@example.com', '9000000005', 'Buxar');

-- READ
SELECT * FROM customers ORDER BY customer_id;

-- UPDATE
UPDATE customers SET city = 'Greater Noida' WHERE customer_id = 2;

-- Add an account
INSERT INTO accounts (customer_id, account_type, balance)
VALUES (2, 'Current', 7500.00);

-- DELETE only the example customer inserted above (no account references it)
DELETE FROM customers WHERE email = 'kavya.das@example.com';
