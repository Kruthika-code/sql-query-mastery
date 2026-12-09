/*
Dataset: Delivery_Orders

+--------+---------------+-----------+--------------+-------------+
| del_id | restaurant    | city      | order_val_inr| prep_mins   |
+--------+---------------+-----------+--------------+-------------+
| 1      | Meghana Foods | Bengaluru | 650          | 22          |
| 2      | Truffles      | Bengaluru | 820          | 18          |
| 3      | Saravana Bhav | Chennai   | 410          | 15          |
| 4      | Meghana Foods | Bengaluru | 1150         | 28          |
| 5      | Paradise      | Hyderabad | 940          | 25          |
+--------+---------------+-----------+--------------+-------------+
*/

-- 1. Count the total number of delivery orders in the table.
SELECT COUNT(*) AS total_orders 
FROM Delivery_Orders;

-- 2. Find the total order_val_inr across all orders.
SELECT SUM(order_val_inr) AS total_order_value_inr 
FROM Delivery_Orders;

-- 3. Calculate the average prep_mins across all orders.
SELECT AVG(prep_mins) AS avg_prep_mins 
FROM Delivery_Orders;

-- 4. Find the lowest and highest order_val_inr in a single query.
SELECT MIN(order_val_inr) AS lowest_order_inr, MAX(order_val_inr) AS highest_order_inr 
FROM Delivery_Orders;

-- 5. Find the total order_val_inr for orders in 'Bengaluru'.
SELECT SUM(order_val_inr) AS bengaluru_total_inr 
FROM Delivery_Orders
WHERE city = 'Bengaluru';
