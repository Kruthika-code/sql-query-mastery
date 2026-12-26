/* ===============================================================================
   PROJECT LEVEL 18: FOOD DELIVERY & RESTAURANT ORDER SYSTEM
   ===============================================================================
   Tables:
   1. Restaurants (restaurant_id, name, cuisine, city, rating)
   2. MenuItems   (item_id, restaurant_id, item_name, price_inr, is_veg)
   3. Orders      (order_id, item_id, customer_name, quantity, order_date, status, delivery_mins)

   Sample Data Overview:
   Restaurants:
   1 | Spice Garden    | South Indian | Bengaluru | 4.6
   2 | Tandoor Express | North Indian | Mumbai    | 4.3
   3 | Bowl & Wok      | Asian        | Bengaluru | 4.8
   4 | Crust & Co      | Italian      | Hyderabad | 4.1

   MenuItems:
   101 | 1 | Masala Dosa       | 120 | TRUE
   102 | 1 | Filter Coffee     | 60  | TRUE
   103 | 2 | Butter Chicken    | 340 | FALSE
   104 | 3 | Hakka Noodles     | 220 | TRUE
   105 | 4 | Margherita Pizza  | 390 | TRUE
   106 | 2 | Garlic Naan       | 75  | TRUE

   Orders:
   1 | 101 | Kiran Rao      | 2 | 2026-12-24 | Delivered | 28
   2 | 103 | Meera Nair     | 1 | 2026-12-25 | Delivered | 45
   3 | 104 | Arjun Menon    | 3 | 2026-12-25 | Delivered | 32
   4 | 105 | Priya Sharma   | 1 | 2026-12-26 | Preparing | NULL
   5 | 102 | Kiran Rao      | 4 | 2026-12-26 | Cancelled | NULL
   =============================================================================== */

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Restaurants, MenuItems, and Orders tables with PKs and FKs.
CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cuisine VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    rating DECIMAL(2,1) NOT NULL
);

CREATE TABLE MenuItems (
    item_id INT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    price_inr INT NOT NULL,
    is_veg BOOLEAN NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    item_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    delivery_mins INT,
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

-- Task 2: Insert the sample data.
INSERT INTO Restaurants (restaurant_id, name, cuisine, city, rating) VALUES
(1, 'Spice Garden', 'South Indian', 'Bengaluru', 4.6),
(2, 'Tandoor Express', 'North Indian', 'Mumbai', 4.3),
(3, 'Bowl & Wok', 'Asian', 'Bengaluru', 4.8),
(4, 'Crust & Co', 'Italian', 'Hyderabad', 4.1);

INSERT INTO MenuItems (item_id, restaurant_id, item_name, price_inr, is_veg) VALUES
(101, 1, 'Masala Dosa', 120, TRUE),
(102, 1, 'Filter Coffee', 60, TRUE),
(103, 2, 'Butter Chicken', 340, FALSE),
(104, 3, 'Hakka Noodles', 220, TRUE),
(105, 4, 'Margherita Pizza', 390, TRUE),
(106, 2, 'Garlic Naan', 75, TRUE);

INSERT INTO Orders (order_id, item_id, customer_name, quantity, order_date, status, delivery_mins) VALUES
(1, 101, 'Kiran Rao', 2, '2026-12-24', 'Delivered', 28),
(2, 103, 'Meera Nair', 1, '2026-12-25', 'Delivered', 45),
(3, 104, 'Arjun Menon', 3, '2026-12-25', 'Delivered', 32),
(4, 105, 'Priya Sharma', 1, '2026-12-26', 'Preparing', NULL),
(5, 102, 'Kiran Rao', 4, '2026-12-26', 'Cancelled', NULL);

-- -----------------------------------------------------------------------------
-- PART B: ANALYTICAL & ORDER QUERIES (JOIN, GROUP BY, HAVING, CASE, COALESCE)
-- -----------------------------------------------------------------------------

-- Task 3: List all 'Delivered' orders with customer_name, restaurant name, item_name, and total_bill.
SELECT o.customer_name, r.name AS restaurant_name, m.item_name,
    (o.quantity * m.price_inr) AS total_bill
FROM Orders o
INNER JOIN MenuItems m ON o.item_id = m.item_id
INNER JOIN Restaurants r ON m.restaurant_id = r.restaurant_id
WHERE o.status = 'Delivered'
ORDER BY total_bill DESC;

-- Task 4: Categorize each delivered order's delivery speed as 'Fast' (<= 30 mins), 'Normal' (31-40 mins), or 'Delayed' (> 40 mins).
SELECT order_id, customer_name, delivery_mins,
    CASE
        WHEN delivery_mins <= 30 THEN 'Fast'
        WHEN delivery_mins <= 40 THEN 'Normal'
        ELSE 'Delayed'
    END AS delivery_speed
FROM Orders
WHERE status = 'Delivered';

-- Task 5: Find menu items that have never been ordered (using LEFT JOIN).
SELECT m.item_id, m.item_name, r.name AS restaurant_name
FROM MenuItems m
INNER JOIN Restaurants r ON m.restaurant_id = r.restaurant_id
LEFT JOIN Orders o ON m.item_id = o.item_id
WHERE o.order_id IS NULL;

-- Task 6: Calculate total delivered revenue per restaurant (use COALESCE to show 0 for restaurants with no delivered orders).
SELECT r.name AS restaurant_name, r.city,
    COALESCE(SUM(CASE WHEN o.status = 'Delivered' THEN o.quantity * m.price_inr ELSE 0 END), 0) AS delivered_revenue
FROM Restaurants r
LEFT JOIN MenuItems m ON r.restaurant_id = m.restaurant_id
LEFT JOIN Orders o ON m.item_id = o.item_id
GROUP BY r.restaurant_id, r.name, r.city
ORDER BY delivered_revenue DESC;

-- Task 7: Show restaurants whose average delivered order value is greater than 300 INR.
SELECT r.name AS restaurant_name,
    AVG(o.quantity * m.price_inr) AS avg_order_value
FROM Restaurants r
INNER JOIN MenuItems m ON r.restaurant_id = m.restaurant_id
INNER JOIN Orders o ON m.item_id = o.item_id
WHERE o.status = 'Delivered'
GROUP BY r.restaurant_id, r.name
HAVING AVG(o.quantity * m.price_inr) > 300;

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Mark order_id = 4 as 'Delivered' with a delivery time of 35 minutes.
UPDATE Orders
SET status = 'Delivered', delivery_mins = 35
WHERE order_id = 4;

-- Task 9: Apply a 10% price increase to all non-veg menu items (is_veg = FALSE).
UPDATE MenuItems
SET price_inr = ROUND(price_inr * 1.10)
WHERE is_veg = FALSE;

-- Task 10: Delete all 'Cancelled' orders from the Orders table.
DELETE FROM Orders
WHERE status = 'Cancelled';
