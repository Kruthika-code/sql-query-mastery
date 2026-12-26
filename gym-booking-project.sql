/* ===============================================================================
   PROJECT LEVEL 17: GYM MEMBERSHIP & CLASS BOOKING SYSTEM
   ===============================================================================
   Tables:
   1. Classes   (class_id, class_name, trainer_name, category, max_capacity, enrolled_count)
   2. Members   (member_id, full_name, plan_type, expiry_date)
   3. Bookings  (booking_id, class_id, member_id, booking_date, status, fee_inr)

   Sample Data Overview:
   Classes:
   1 | Power Yoga       | Ananya Sharma | MindBody | 15 | 12
   2 | HIIT Blast       | Vikram Rao    | Cardio   | 10 | 10
   3 | Strength Basics  | Kabir Nair    | Weights  | 12 | 5
   4 | Zumba Groove     | Priya Menon   | Cardio   | 20 | 18

   Members:
   101 | Aarav Patel   | Annual  | 2027-01-15
   102 | Diya Verma    | Monthly | 2026-12-20
   103 | Rohan Kulkarni| Quarterly| 2027-02-10
   104 | Sneha Iyer    | Monthly | 2026-12-26

   Bookings (assume reference date is '2026-12-26'):
   1 | 1 | 101 | 2026-12-24 | Confirmed | 300
   2 | 2 | 102 | 2026-12-25 | Confirmed | 450
   3 | 4 | 103 | 2026-12-25 | Attended  | 350
   4 | 1 | 104 | 2026-12-26 | Confirmed | 300
   5 | 3 | 101 | 2026-12-20 | Cancelled | 400
   =============================================================================== */

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create the Classes, Members, and Bookings tables with primary and foreign keys.
CREATE TABLE Classes (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    trainer_name VARCHAR(100) NOT NULL,
    category VARCHAR(40) NOT NULL,
    max_capacity INT NOT NULL,
    enrolled_count INT NOT NULL
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    plan_type VARCHAR(20) NOT NULL,
    expiry_date DATE NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    class_id INT NOT NULL,
    member_id INT NOT NULL,
    booking_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    fee_inr INT NOT NULL DEFAULT 300,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- Task 2: Insert the sample records into Classes, Members, and Bookings.
INSERT INTO Classes (class_id, class_name, trainer_name, category, max_capacity, enrolled_count) VALUES
(1, 'Power Yoga', 'Ananya Sharma', 'MindBody', 15, 12),
(2, 'HIIT Blast', 'Vikram Rao', 'Cardio', 10, 10),
(3, 'Strength Basics', 'Kabir Nair', 'Weights', 12, 5),
(4, 'Zumba Groove', 'Priya Menon', 'Cardio', 20, 18);

INSERT INTO Members (member_id, full_name, plan_type, expiry_date) VALUES
(101, 'Aarav Patel', 'Annual', '2027-01-15'),
(102, 'Diya Verma', 'Monthly', '2026-12-20'),
(103, 'Rohan Kulkarni', 'Quarterly', '2027-02-10'),
(104, 'Sneha Iyer', 'Monthly', '2026-12-26');

INSERT INTO Bookings (booking_id, class_id, member_id, booking_date, status, fee_inr) VALUES
(1, 1, 101, '2026-12-24', 'Confirmed', 300),
(2, 2, 102, '2026-12-25', 'Confirmed', 450),
(3, 4, 103, '2026-12-25', 'Attended', 350),
(4, 1, 104, '2026-12-26', 'Confirmed', 300),
(5, 3, 101, '2026-12-20', 'Cancelled', 400);

-- -----------------------------------------------------------------------------
-- PART B: ANALYTICAL & BOOKING QUERIES (JOIN, GROUP BY, CASE)
-- -----------------------------------------------------------------------------

-- Task 3: List all active ('Confirmed') bookings with member full_name, class_name, and trainer_name.
 SELECT m.full_name, c.class_name, c.trainer_name, b.booking_date
FROM Bookings b
INNER JOIN Members m ON b.member_id = m.member_id
INNER JOIN Classes c ON b.class_id = c.class_id
WHERE b.status = 'Confirmed'
ORDER BY b.booking_date ASC;

-- Task 4: Classify each member's subscription as 'Expired' (expiry_date < '2026-12-26') or 'Active / Expiring Today'.
SELECT member_id, full_name, plan_type, expiry_date,
    CASE
        WHEN expiry_date < '2026-12-26' THEN 'Expired'
        ELSE 'Active / Expiring Today'
    END AS membership_status
FROM Members;

-- Task 5: Calculate days remaining (or overdue) until membership expiry relative to '2026-12-26'.
SELECT full_name, expiry_date,
    DATEDIFF(expiry_date, '2026-12-26') AS days_until_expiry
FROM Members
ORDER BY days_until_expiry ASC;

-- Task 6: Count how many bookings each class has received (include classes with 0 bookings using LEFT JOIN).
SELECT c.class_name, c.trainer_name, COUNT(b.booking_id) AS total_bookings
FROM Classes c
LEFT JOIN Bookings b ON c.class_id = b.class_id
GROUP BY c.class_id, c.class_name, c.trainer_name
ORDER BY total_bookings DESC, c.class_name ASC;

-- Task 7: Find classes where available spots are 3 or fewer (nearly full / full alert).
SELECT class_id, class_name, (max_capacity - enrolled_count) AS spots_left
FROM Classes
WHERE (max_capacity - enrolled_count) <= 3;

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Mark booking_id = 1 as 'Attended'.
UPDATE Bookings
SET status = 'Attended'
WHERE booking_id = 1;

-- Task 9: Increase max_capacity by 5 for 'HIIT Blast' (class_id = 2) due to high demand.
UPDATE Classes
SET max_capacity = max_capacity + 5
WHERE class_id = 2;

-- Task 10: Remove the cancelled booking record (booking_id = 5) from Bookings.
DELETE FROM Bookings
WHERE booking_id = 5;
