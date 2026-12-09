/*
Dataset: Sales_Transactions

+---------+----------------+--------------+----------+------------+
| sale_id | category       | payment_mode | amount   | sale_date  |
+---------+----------------+--------------+----------+------------+
| 1       | Electronics    | UPI          | 15000    | 2026-01-10 |
| 2       | Groceries      | Card         | 2400     | 2026-01-11 |
| 3       | Electronics    | Card         | 22000    | 2026-01-12 |
| 4       | Apparel        | UPI          | 3500     | 2026-01-12 |
| 5       | Groceries      | UPI          | 1800     | 2026-01-13 |
| 6       | Electronics    | UPI          | 9500     | 2026-01-14 |
+---------+----------------+--------------+----------+------------+
*/

-- 1. Find the total sales amount for each product category.
SELECT category, SUM(amount) AS total_sales 
FROM Sales_Transactions 
GROUP BY category;

-- 2. Count the number of transactions for each payment_mode.
SELECT payment_mode, COUNT(*) AS transaction_count 
FROM Sales_Transactions 
GROUP BY payment_mode;

-- 3. Find the average transaction amount per category, ordered from highest to lowest average.
SELECT category, AVG(amount) AS avg_amount 
FROM Sales_Transactions 
GROUP BY category 
ORDER BY avg_amount DESC;

-- 4. Find the highest single sale amount in each category.
SELECT category, MAX(amount) AS max_sale 
FROM Sales_Transactions 
GROUP BY category;

-- 5. Count how many transactions happened on each sale_date.
SELECT sale_date, COUNT(*) AS daily_orders 
FROM Sales_Transactions 
GROUP BY sale_date 
ORDER BY sale_date ASC;
