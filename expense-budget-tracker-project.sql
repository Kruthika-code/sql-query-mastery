/*
===============================================================================
PROJECT LEVEL 20: PERSONAL EXPENSE & BUDGET TRACKER
===============================================================================
Tables:
  1. Budgets       (budget_id, category, monthly_limit_inr, budget_month)
  2. Payment_Modes (mode_id, mode_name, provider_type)
  3. Expenses      (expense_id, category, mode_id, title, amount_inr, expense_date)

Sample Data Overview:
  Budgets (for budget_month = '2026-03'):
    1 | Food & Dining | 6000.00 | 2026-03
    2 | Transport     | 2500.00 | 2026-03
    3 | Study & Books | 3000.00 | 2026-03
    4 | Utilities     | 2000.00 | 2026-03
    5 | Shopping      | 4000.00 | 2026-03

  Payment_Modes:
    1 | UPI        | Digital Wallet / Bank
    2 | Debit Card | Bank
    3 | Cash       | Physical

  Expenses:
    101 | Food & Dining | 1 | South Indian breakfast & tiffin | 420.00  | 2026-03-02
    102 | Transport     | 1 | Metro & local bus pass top-up   | 950.00  | 2026-03-04
    103 | Study & Books | 2 | SQL & Data Engineering books   | 1850.00 | 2026-03-07
    104 | Food & Dining | 1 | Weekend dinner with family     | 2150.00 | 2026-03-09
    105 | Utilities     | 1 | Mobile data & internet bill    | 799.00  | 2026-03-12
    106 | Food & Dining | 2 | Groceries & pantry restock     | 3800.00 | 2026-03-15
===============================================================================
*/

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Budgets, Payment_Modes, and Expenses tables with primary and foreign keys.
CREATE TABLE Budgets (
    budget_id INT PRIMARY KEY,
    category VARCHAR(50) NOT NULL UNIQUE,
    monthly_limit_inr DECIMAL(10,2) NOT NULL,
    budget_month VARCHAR(7) NOT NULL
);

CREATE TABLE Payment_Modes (
    mode_id INT PRIMARY KEY,
    mode_name VARCHAR(30) NOT NULL,
    provider_type VARCHAR(40) NOT NULL
);

CREATE TABLE Expenses (
    expense_id INT PRIMARY KEY,
    category VARCHAR(50) NOT NULL,
    mode_id INT NOT NULL,
    title VARCHAR(120) NOT NULL,
    amount_inr DECIMAL(10,2) NOT NULL,
    expense_date DATE NOT NULL,
    FOREIGN KEY (category) REFERENCES Budgets(category),
    FOREIGN KEY (mode_id) REFERENCES Payment_Modes(mode_id)
);

-- Task 2: Insert sample records into Budgets, Payment_Modes, and Expenses.
INSERT INTO Budgets (budget_id, category, monthly_limit_inr, budget_month) VALUES
(1, 'Food & Dining', 6000.00, '2026-03'),
(2, 'Transport', 2500.00, '2026-03'),
(3, 'Study & Books', 3000.00, '2026-03'),
(4, 'Utilities', 2000.00, '2026-03'),
(5, 'Shopping', 4000.00, '2026-03');

INSERT INTO Payment_Modes (mode_id, mode_name, provider_type) VALUES
(1, 'UPI', 'Digital Wallet / Bank'),
(2, 'Debit Card', 'Bank'),
(3, 'Cash', 'Physical');

INSERT INTO Expenses (expense_id, category, mode_id, title, amount_inr, expense_date) VALUES
(101, 'Food & Dining', 1, 'South Indian breakfast & tiffin', 420.00, '2026-03-02'),
(102, 'Transport', 1, 'Metro & local bus pass top-up', 950.00, '2026-03-04'),
(103, 'Study & Books', 2, 'SQL & Data Engineering books', 1850.00, '2026-03-07'),
(104, 'Food & Dining', 1, 'Weekend dinner with family', 2150.00, '2026-03-09'),
(105, 'Utilities', 1, 'Mobile data & internet bill', 799.00, '2026-03-12'),
(106, 'Food & Dining', 2, 'Groceries & pantry restock', 3800.00, '2026-03-15');

-- -----------------------------------------------------------------------------
-- PART B: BUDGET VS. ACTUAL ANALYTICS (JOIN, GROUP BY, HAVING, CASE)
-- -----------------------------------------------------------------------------

-- Task 3: Show every budget category with monthly_limit_inr, total_spent_inr (0 if none), remaining_inr, and budget_status ('Overspent', 'Near Limit (>=80%)', or 'Within Budget').
SELECT
    b.category,
    b.monthly_limit_inr,
    COALESCE(SUM(e.amount_inr), 0.00) AS total_spent_inr,
    b.monthly_limit_inr - COALESCE(SUM(e.amount_inr), 0.00) AS remaining_inr,
    CASE
        WHEN COALESCE(SUM(e.amount_inr), 0.00) > b.monthly_limit_inr THEN 'Overspent'
        WHEN COALESCE(SUM(e.amount_inr), 0.00) >= b.monthly_limit_inr * 0.80 THEN 'Near Limit (>=80%)'
        ELSE 'Within Budget'
    END AS budget_status
FROM Budgets b
LEFT JOIN Expenses e ON b.category = e.category
GROUP BY b.budget_id, b.category, b.monthly_limit_inr
ORDER BY remaining_inr ASC;

-- Task 4: Find categories that have already exceeded their monthly_limit_inr.
SELECT
    b.category,
    b.monthly_limit_inr,
    SUM(e.amount_inr) AS total_spent_inr,
    SUM(e.amount_inr) - b.monthly_limit_inr AS overspent_by_inr
FROM Budgets b
INNER JOIN Expenses e ON b.category = e.category
GROUP BY b.budget_id, b.category, b.monthly_limit_inr
HAVING SUM(e.amount_inr) > b.monthly_limit_inr;

-- Task 5: Summarize total spending and transaction count by payment mode (include unused payment modes).
SELECT
    pm.mode_name,
    COUNT(e.expense_id) AS txn_count,
    COALESCE(SUM(e.amount_inr), 0.00) AS total_paid_inr
FROM Payment_Modes pm
LEFT JOIN Expenses e ON pm.mode_id = e.mode_id
GROUP BY pm.mode_id, pm.mode_name
ORDER BY total_paid_inr DESC;

-- Task 6: List all expenses above 1000.00 INR with expense_date, category, title, payment mode_name, and amount_inr.
SELECT
    e.expense_date,
    e.category,
    e.title,
    pm.mode_name,
    e.amount_inr
FROM Expenses e
INNER JOIN Payment_Modes pm ON e.mode_id = pm.mode_id
WHERE e.amount_inr > 1000.00
ORDER BY e.amount_inr DESC;

-- Task 7: Calculate total overall budget across all categories vs. total actual spending so far.
SELECT
    (SELECT SUM(monthly_limit_inr) FROM Budgets) AS total_monthly_budget_inr,
    (SELECT COALESCE(SUM(amount_inr), 0.00) FROM Expenses) AS total_actual_spent_inr,
    (SELECT SUM(monthly_limit_inr) FROM Budgets) - (SELECT COALESCE(SUM(amount_inr), 0.00) FROM Expenses) AS net_remaining_inr;

-- -----------------------------------------------------------------------------
-- PART C: BUDGET & EXPENSE MAINTENANCE (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Increase the monthly_limit_inr for 'Food & Dining' by 1500.00 to account for grocery restocking.
UPDATE Budgets
SET monthly_limit_inr = monthly_limit_inr + 1500.00
WHERE category = 'Food & Dining';

-- Task 9: Correct expense_id = 105 amount_inr to 899.00.
UPDATE Expenses
SET amount_inr = 899.00
WHERE expense_id = 105;

-- Task 10: Delete expense_id = 101 if it was logged by mistake.
DELETE FROM Expenses
WHERE expense_id = 101;
