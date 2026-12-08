-- 1. Customers and their accounts
SELECT c.customer_name, a.account_id, a.account_type, a.balance
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id
ORDER BY c.customer_id, a.account_id;

-- 2. Total and average account balances
SELECT SUM(balance) AS total_balance, AVG(balance) AS average_balance
FROM accounts;

-- 3. Accounts with balance above the average (subquery)
SELECT c.customer_name, a.account_id, a.balance
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id
WHERE a.balance > (SELECT AVG(balance) FROM accounts)
ORDER BY a.balance DESC;

-- 4. Transaction count and total amount by type
SELECT transaction_type, COUNT(*) AS transaction_count, SUM(amount) AS total_amount
FROM transactions GROUP BY transaction_type;

-- 5. Customers with more than one account
SELECT c.customer_id, c.customer_name, COUNT(a.account_id) AS account_count
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(a.account_id) > 1;

-- 6. Full transaction history with customer details
SELECT c.customer_name, a.account_id, t.transaction_type, t.amount,
       t.transaction_date, t.description
FROM transactions t
JOIN accounts a ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
ORDER BY t.transaction_date DESC;

-- 7. Accounts with no transactions (LEFT JOIN)
SELECT a.account_id, a.account_type, a.balance
FROM accounts a LEFT JOIN transactions t ON t.account_id = a.account_id
WHERE t.transaction_id IS NULL;

-- 8. Deposit and withdrawal totals per account
SELECT account_id,
       SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE 0 END) AS deposits,
       SUM(CASE WHEN transaction_type = 'Withdrawal' THEN amount ELSE 0 END) AS withdrawals
FROM transactions GROUP BY account_id ORDER BY account_id;
