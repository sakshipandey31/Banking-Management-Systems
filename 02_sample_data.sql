-- Fictional sample data only
INSERT INTO customers (customer_name, email, phone, city) VALUES
('Rahul Sharma', 'rahul.sharma@example.com', '9000000001', 'Delhi'),
('Priya Singh', 'priya.singh@example.com', '9000000002', 'Noida'),
('Amit Kumar', 'amit.kumar@example.com', '9000000003', 'Patna'),
('Neha Verma', 'neha.verma@example.com', '9000000004', 'Jaipur');

INSERT INTO accounts (customer_id, account_type, balance) VALUES
(1, 'Savings', 25000.00),
(1, 'Current', 12000.00),
(2, 'Savings', 50000.00),
(3, 'Savings', 15000.00),
(4, 'Current', 32000.00);

INSERT INTO transactions (account_id, transaction_type, amount, description) VALUES
(1, 'Deposit', 5000.00, 'Salary credit'),
(1, 'Withdrawal', 2000.00, 'ATM withdrawal'),
(2, 'Deposit', 3000.00, 'Business payment'),
(3, 'Deposit', 10000.00, 'Funds transfer in'),
(3, 'Withdrawal', 1500.00, 'Utility payment'),
(4, 'Deposit', 2500.00, 'Cash deposit'),
(5, 'Withdrawal', 4000.00, 'Vendor payment');
