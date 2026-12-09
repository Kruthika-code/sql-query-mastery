/*
Datasets: Customers & Orders

+-------------+---------------+------------+
| customer_id | customer_name | city       |
+-------------+---------------+------------+
| 1           | Ananya        | Bengaluru  |
| 2           | Rohan         | Mysuru     |
| 3           | Meera         | Hubballi   |
| 4           | Karthik       | Mangaluru  |
+-------------+---------------+------------+

+----------+-------------+--------------+------------+
| order_id | customer_id | product_name | amount_inr |
+----------+-------------+--------------+------------+
| 501      | 1           | Headphones   | 2499       |
| 502      | 1           | Mechanical KB| 4200       |
| 503      | 3           | Webcam       | 1850       |
| 504      | NULL        | USB Hub      | 999        |
+----------+-------------+--------------+------------+
*/
-- 1. List all customers and their order_id and product_name, including customers who have placed NO orders (use LEFT JOIN).
SELECT Customers.customer_name, Orders.order_id, Orders.product_name 
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id;

-- 2. Find all customers who have placed NO orders at all (filter for NULL after a LEFT JOIN).
SELECT Customers.customer_name, Customers.city 
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;

-- 3. List all orders along with customer_name, including orders that are not linked to any customer (use LEFT JOIN from Orders to Customers).
SELECT Orders.order_id, Orders.product_name, Orders.amount_inr, Customers.customer_name 
FROM Orders
LEFT JOIN Customers ON Orders.customer_id = Customers.customer_id;

-- 4. Find all customers and their order_id or product_name where product_name is 'Headphones' or no order exists.
SELECT Customers.customer_name, Orders.order_id, Orders.product_name 
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id
WHERE Orders.product_name = 'Headphones' OR Orders.order_id IS NULL;

-- 5. List all customers from 'Bengaluru' or 'Mysuru' along with any matching order_id and amount_inr (use LEFT JOIN).
SELECT Customers.customer_name, Customers.city, Orders.order_id, Orders.amount_inr 
FROM Customers
LEFT JOIN Orders ON Customers.customer_id = Orders.customer_id
WHERE Customers.city IN ('Bengaluru', 'Mysuru');
