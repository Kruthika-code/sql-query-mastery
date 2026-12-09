/*
Datasets: Products & Order_Items

+------------+------------------+------------+
| product_id | product_name     | unit_price |
+------------+------------------+------------+
| 1          | Mechanical Keys  | 4500       |
| 2          | Wireless Mouse   | 1800       |
| 3          | 27-inch Monitor  | 19500      |
| 4          | Desk Lamp        | 1200       |
| 5          | USB-C Dock       | 3200       |
+------------+------------------+------------+

+---------+------------+----------+
| item_id | product_id | quantity |
+---------+------------+----------+
| 10      | 1          | 4        |
| 11      | 2          | 10       |
| 12      | 3          | 2        |
| 13      | 1          | 3        |
+---------+------------+----------+
*/

-- 1. Find all products whose unit_price is higher than the average unit_price across all products.
SELECT product_name, unit_price
FROM Products
WHERE unit_price > (SELECT AVG(unit_price) FROM Products);

-- 2. Find the product_name and unit_price of the most expensive product.
SELECT product_name, unit_price
FROM Products
WHERE unit_price = (SELECT MAX(unit_price) FROM Products);

-- 3. Find all products that have appeared at least once in Order_Items (use IN with a subquery).
SELECT product_name, unit_price
FROM Products
WHERE product_id IN (SELECT DISTINCT product_id FROM Order_Items);

-- 4. Find all products that have NEVER appeared in Order_Items (use NOT IN with a subquery).
SELECT product_name, unit_price
FROM Products
WHERE product_id NOT IN (SELECT DISTINCT product_id FROM Order_Items WHERE product_id IS NOT NULL);

-- 5. Find all products whose unit_price is strictly less than the 27-inch Monitor's price.
SELECT product_name, unit_price
FROM Products
WHERE unit_price < (SELECT unit_price FROM Products WHERE product_name = '27-inch Monitor');
