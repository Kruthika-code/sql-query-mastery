/*
===============================================================================
PROJECT LEVEL 16: SMART LIBRARY & BOOK LENDING SYSTEM
===============================================================================
Tables:
  1. Books         (book_id, title, author, genre, total_copies, available_copies)
  2. Members       (member_id, full_name, membership_type, joined_date)
  3. Lending_Logs  (loan_id, book_id, member_id, borrow_date, due_date, return_date, fine_per_day_inr)

Sample Data Overview:
  Books:
    1 | Clean Code                  | Robert C. Martin | Tech     | 4 | 2
    2 | Designing Data-Intensive Apps | Martin Kleppmann | Tech     | 3 | 1
    3 | Atomic Habits               | James Clear      | SelfHelp | 5 | 4
    4 | The Alchemist               | Paulo Coelho     | Fiction  | 2 | 2

  Members:
    101 | Kavya Rao     | Student | 2025-08-01
    102 | Rohan Naik    | Faculty | 2024-06-15
    103 | Meera Hegde   | Student | 2026-01-10
    104 | Siddharth Iyer| General | 2025-11-20

  Lending_Logs (assume reference date is '2026-03-15' for overdue checks):
    1 | 1 | 101 | 2026-02-20 | 2026-03-06 | NULL       | 5
    2 | 2 | 102 | 2026-02-25 | 2026-03-11 | NULL       | 5
    3 | 1 | 103 | 2026-03-01 | 2026-03-15 | NULL       | 5
    4 | 3 | 101 | 2026-02-01 | 2026-02-15 | 2026-02-14 | 5
    5 | 2 | 104 | 2026-01-10 | 2026-01-24 | 2026-01-20 | 5
===============================================================================
*/

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create the Books, Members, and Lending_Logs tables with primary and foreign keys.
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(40) NOT NULL,
    total_copies INT NOT NULL,
    available_copies INT NOT NULL
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    membership_type VARCHAR(20) NOT NULL,
    joined_date DATE NOT NULL
);

CREATE TABLE Lending_Logs (
    loan_id INT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    fine_per_day_inr INT NOT NULL DEFAULT 5,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- Task 2: Insert the sample records into Books, Members, and Lending_Logs.
INSERT INTO Books (book_id, title, author, genre, total_copies, available_copies) VALUES
(1, 'Clean Code', 'Robert C. Martin', 'Tech', 4, 2),
(2, 'Designing Data-Intensive Apps', 'Martin Kleppmann', 'Tech', 3, 1),
(3, 'Atomic Habits', 'James Clear', 'SelfHelp', 5, 4),
(4, 'The Alchemist', 'Paulo Coelho', 'Fiction', 2, 2);

INSERT INTO Members (member_id, full_name, membership_type, joined_date) VALUES
(101, 'Kavya Rao', 'Student', '2025-08-01'),
(102, 'Rohan Naik', 'Faculty', '2024-06-15'),
(103, 'Meera Hegde', 'Student', '2026-01-10'),
(104, 'Siddharth Iyer', 'General', '2025-11-20');

INSERT INTO Lending_Logs (loan_id, book_id, member_id, borrow_date, due_date, return_date, fine_per_day_inr) VALUES
(1, 1, 101, '2026-02-20', '2026-03-06', NULL, 5),
(2, 2, 102, '2026-02-25', '2026-03-11', NULL, 5),
(3, 1, 103, '2026-03-01', '2026-03-15', NULL, 5),
(4, 3, 101, '2026-02-01', '2026-02-15', '2026-02-14', 5),
(5, 2, 104, '2026-01-10', '2026-01-24', '2026-01-20', 5);

-- -----------------------------------------------------------------------------
-- PART B: ANALYTICAL & LENDING QUERIES (JOIN, GROUP BY, CASE)
-- -----------------------------------------------------------------------------

-- Task 3: List all currently unreturned loans (return_date IS NULL) with member full_name, book title, and due_date.
SELECT
    m.full_name,
    b.title,
    l.borrow_date,
    l.due_date
FROM Lending_Logs l
INNER JOIN Members m ON l.member_id = m.member_id
INNER JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
ORDER BY l.due_date ASC;

-- Task 4: Classify each unreturned loan as 'Overdue' (due_date < '2026-03-15') or 'Active / Due Today' (due_date >= '2026-03-15').
SELECT
    l.loan_id,
    m.full_name,
    b.title,
    l.due_date,
    CASE
        WHEN l.due_date < '2026-03-15' THEN 'Overdue'
        ELSE 'Active / Due Today'
    END AS loan_status
FROM Lending_Logs l
INNER JOIN Members m ON l.member_id = m.member_id
INNER JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL;

-- Task 5: Calculate overdue days and estimated fine (overdue_days * fine_per_day_inr) for unreturned loans past '2026-03-15'.
SELECT
    m.full_name,
    b.title,
    l.due_date,
    DATEDIFF('2026-03-15', l.due_date) AS overdue_days,
    DATEDIFF('2026-03-15', l.due_date) * l.fine_per_day_inr AS estimated_fine_inr
FROM Lending_Logs l
INNER JOIN Members m ON l.member_id = m.member_id
INNER JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
  AND l.due_date < '2026-03-15';

-- Task 6: Count how many loans each member has made in total (include members with 0 loans using LEFT JOIN).
SELECT
    m.full_name,
    m.membership_type,
    COUNT(l.loan_id) AS total_loans
FROM Members m
LEFT JOIN Lending_Logs l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name, m.membership_type
ORDER BY total_loans DESC, m.full_name ASC;

-- Task 7: Find books where available_copies is less than half of total_copies (low-stock alert).
SELECT
    book_id,
    title,
    genre,
    available_copies,
    total_copies
FROM Books
WHERE available_copies < (total_copies / 2.0);

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Record book return for loan_id = 1 on '2026-03-15' and increment available_copies for book_id = 1 by 1.
UPDATE Lending_Logs
SET return_date = '2026-03-15'
WHERE loan_id = 1;

UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 1;

-- Task 9: Add 2 new copies to 'The Alchemist' (book_id = 4) in both total_copies and available_copies.
UPDATE Books
SET total_copies = total_copies + 2,
    available_copies = available_copies + 2
WHERE book_id = 4;

-- Task 10: Delete a cancelled/erroneous lending record (for example, removing returned loan_id = 5 from Lending_Logs).
DELETE FROM Lending_Logs
WHERE loan_id = 5;
