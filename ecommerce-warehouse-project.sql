/*
===============================================================================
PROJECT LEVEL 18: E-COMMERCE INVENTORY & SALES WAREHOUSE
===============================================================================
Tables:
  1. Suppliers (supplier_id, supplier_name, city, lead_time_days)
  2. Products  (product_id, product_name, category, supplier_id, unit_price_inr,
                stock_qty, reorder_level)
  3. Orders    (order_id, product_id, qty_ordered, order_status, order_date)

Sample Data Overview:
  Suppliers:
    1 | Apex Tech Supply | Bengaluru | 3
    2 | Bharat Home Goods| Mumbai    | 5
    3 | Deccan Apparel   | Chennai   | 4

  Products:
    10 | USB-C Hub       | Electronics | 1 | 1800.00 | 45 | 15
    11 | Mechanical KB   | Electronics | 1 | 4200.00 | 8  | 12
    12 | Ceramic Mug Set | Home        | 2 | 950.00  | 60 | 20
    13 | Cotton Hoodie   | Apparel     | 3 | 1600.00 | 6  | 10
    14 | Desk Mat XL     | Electronics | 1 | 1100.00 | 14 | 15

  Orders:
    5001 | 10 | 5  | Delivered | 2026-03-01
    5002 | 11 | 3  | Delivered | 2026-03-02
    5003 | 12 | 12 | Delivered | 2026-03-03
    5004 | 13 | 4  | Shipped   | 2026-03-04
    5005 | 10 | 2  | Cancelled | 2026-03-05
    5006 | 14 | 6  | Delivered | 2026-03-06
===============================================================================
*/

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Suppliers, Products, and Orders tables with primary and foreign keys.
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    lead_time_days INT NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(40) NOT NULL,
    supplier_id INT NOT NULL,
    unit_price_inr DECIMAL(10,2) NOT NULL,
    stock_qty INT NOT NULL,
    reorder_level INT NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    qty_ordered INT NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Task 2: Insert sample records into Suppliers, Products, and Orders.
INSERT INTO Suppliers (supplier_id, supplier_name, city, lead_time_days) VALUES
(1, 'Apex Tech Supply', 'Bengaluru', 3),
(2, 'Bharat Home Goods', 'Mumbai', 5),
(3, 'Deccan Apparel', 'Chennai', 4);

INSERT INTO Products (product_id, product_name, category, supplier_id, unit_price_inr, stock_qty, reorder_level) VALUES
(10, 'USB-C Hub', 'Electronics', 1, 1800.00, 45, 15),
(11, 'Mechanical KB', 'Electronics', 1, 4200.00, 8, 12),
(12, 'Ceramic Mug Set', 'Home', 2, 950.00, 60, 20),
(13, 'Cotton Hoodie', 'Apparel', 3, 1600.00, 6, 10),
(14, 'Desk Mat XL', 'Electronics', 1, 1100.00, 14, 15);

INSERT INTO Orders (order_id, product_id, qty_ordered, order_status, order_date) VALUES
(5001, 10, 5, 'Delivered', '2026-03-01'),
(5002, 11, 3, 'Delivered', '2026-03-02'),
(5003, 12, 12, 'Delivered', '2026-03-03'),
(5004, 13, 4, 'Shipped', '2026-03-04'),
(5005, 10, 2, 'Cancelled', '2026-03-05'),
(5006, 14, 6, 'Delivered', '2026-03-06');

-- -----------------------------------------------------------------------------
-- PART B: INVENTORY & SALES WAREHOUSE ANALYTICS (JOIN, GROUP BY, CASE)
-- -----------------------------------------------------------------------------

-- Task 3: Flag every product's stock health as 'Reorder Now' (stock_qty <= reorder_level) or 'Healthy Stock' (stock_qty > reorder_level), including supplier_name.
SELECT
    p.product_id,
    p.product_name,
    s.supplier_name,
    p.stock_qty,
    p.reorder_level,
    CASE
        WHEN p.stock_qty <= p.reorder_level THEN 'Reorder Now'
        ELSE 'Healthy Stock'
    END AS stock_status
FROM Products p
INNER JOIN Suppliers s ON p.supplier_id = s.supplier_id
ORDER BY p.product_id ASC;

-- Task 4: Calculate total realized revenue (qty_ordered * unit_price_inr) per category for 'Delivered' orders only.
SELECT
    p.category,
    SUM(o.qty_ordered * p.unit_price_inr) AS delivered_revenue_inr
FROM Orders o
INNER JOIN Products p ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY delivered_revenue_inr DESC;

-- Task 5: Calculate current warehouse inventory valuation (stock_qty * unit_price_inr) for each product.
SELECT
    product_id,
    product_name,
    category,
    stock_qty * unit_price_inr AS inventory_value_inr
FROM Products
ORDER BY inventory_value_inr DESC;

-- Task 6: Find total units sold (SUM of qty_ordered) for non-cancelled orders per product, including products with 0 qualifying orders.
SELECT
    p.product_id,
    p.product_name,
    COALESCE(SUM(o.qty_ordered), 0) AS total_units_sold
FROM Products p
LEFT JOIN Orders o
    ON p.product_id = o.product_id
   AND o.order_status != 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY total_units_sold DESC;

-- Task 7: Find suppliers whose products have a combined stock_qty less than 30.
SELECT
    s.supplier_id,
    s.supplier_name,
    s.city,
    SUM(p.stock_qty) AS total_supplied_stock
FROM Suppliers s
INNER JOIN Products p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_id, s.supplier_name, s.city
HAVING SUM(p.stock_qty) < 30;

-- -----------------------------------------------------------------------------
-- PART C: WAREHOUSE OPERATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Restock all products currently at or below reorder_level by adding 25 units to stock_qty.
UPDATE Products
SET stock_qty = stock_qty + 25
WHERE stock_qty <= reorder_level;

-- Task 9: Mark order_id = 5004 as 'Delivered'.
UPDATE Orders
SET order_status = 'Delivered'
WHERE order_id = 5004;

-- Task 10: Delete all 'Cancelled' orders from Orders.
DELETE FROM Orders
WHERE order_status = 'Cancelled';
