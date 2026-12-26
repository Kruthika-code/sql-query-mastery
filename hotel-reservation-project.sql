/* ===============================================================================
   PROJECT LEVEL 20: HOTEL ROOM & RESERVATION SYSTEM
   ===============================================================================
   Tables:
   1. Rooms        (room_id, room_number, room_type, floor_no, nightly_rate_inr, status)
   2. Reservations (reservation_id, room_id, guest_name, check_in, check_out, booking_status)

   Sample Data Overview:
   Rooms:
   1 | 101 | Standard | 1 | 2800 | Occupied
   2 | 204 | Deluxe   | 2 | 4600 | Occupied
   3 | 302 | Suite    | 3 | 8500 | Available
   4 | 405 | Deluxe   | 4 | 4800 | Maintenance

   Reservations (assume reference date is '2026-12-26'):
   1 | 1 | Siddharth Rao | 2026-12-24 | 2026-12-27 | Checked-In
   2 | 2 | Ananya Desai  | 2026-12-25 | 2026-12-28 | Checked-In
   3 | 3 | Rohit Sharma  | 2026-12-20 | 2026-12-22 | Checked-Out
   4 | 1 | Neha Kapoor   | 2026-12-18 | 2026-12-19 | Cancelled
   =============================================================================== */

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Rooms and Reservations tables with primary and foreign keys.
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL UNIQUE,
    room_type VARCHAR(30) NOT NULL,
    floor_no INT NOT NULL,
    nightly_rate_inr INT NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE Reservations (
    reservation_id INT PRIMARY KEY,
    room_id INT NOT NULL,
    guest_name VARCHAR(100) NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    booking_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

-- Task 2: Insert sample rooms and reservations.
INSERT INTO Rooms (room_id, room_number, room_type, floor_no, nightly_rate_inr, status) VALUES
(1, '101', 'Standard', 1, 2800, 'Occupied'),
(2, '204', 'Deluxe', 2, 4600, 'Occupied'),
(3, '302', 'Suite', 3, 8500, 'Available'),
(4, '405', 'Deluxe', 4, 4800, 'Maintenance');

INSERT INTO Reservations (reservation_id, room_id, guest_name, check_in, check_out, booking_status) VALUES
(1, 1, 'Siddharth Rao', '2026-12-24', '2026-12-27', 'Checked-In'),
(2, 2, 'Ananya Desai', '2026-12-25', '2026-12-28', 'Checked-In'),
(3, 3, 'Rohit Sharma', '2026-12-20', '2026-12-22', 'Checked-Out'),
(4, 1, 'Neha Kapoor', '2026-12-18', '2026-12-19', 'Cancelled');

-- -----------------------------------------------------------------------------
-- PART B: ANALYTICAL & RESERVATION QUERIES (JOIN, GROUP BY, HAVING, CASE, COALESCE)
-- -----------------------------------------------------------------------------

-- Task 3: List active ('Checked-In') stays with guest_name, room_number, room_type, nights, and estimated_bill.
SELECT res.guest_name, rm.room_number, rm.room_type,
    DATEDIFF(res.check_out, res.check_in) AS nights,
    DATEDIFF(res.check_out, res.check_in) * rm.nightly_rate_inr AS estimated_bill
FROM Reservations res
INNER JOIN Rooms rm ON res.room_id = rm.room_id
WHERE res.booking_status = 'Checked-In'
ORDER BY estimated_bill DESC;

-- Task 4: Categorize room pricing tiers using CASE.
SELECT room_number, room_type, nightly_rate_inr,
    CASE
        WHEN nightly_rate_inr >= 7000 THEN 'Luxury'
        WHEN nightly_rate_inr >= 4000 THEN 'Upper Midscale'
        ELSE 'Economy'
    END AS rate_tier
FROM Rooms;

-- Task 5: Find rooms that have no 'Checked-In' reservations (using LEFT JOIN).
SELECT rm.room_id, rm.room_number, rm.room_type, rm.status
FROM Rooms rm
LEFT JOIN Reservations res
    ON rm.room_id = res.room_id
    AND res.booking_status = 'Checked-In'
WHERE res.reservation_id IS NULL;

-- Task 6: Calculate total stay revenue per room_type (include 0 for unbooked/non-revenue rooms).
SELECT rm.room_type,
    COALESCE(SUM(
        CASE
            WHEN res.booking_status IN ('Checked-In', 'Checked-Out')
            THEN DATEDIFF(res.check_out, res.check_in) * rm.nightly_rate_inr
            ELSE 0
        END
    ), 0) AS total_revenue
FROM Rooms rm
LEFT JOIN Reservations res ON rm.room_id = res.room_id
GROUP BY rm.room_type
ORDER BY total_revenue DESC;

-- Task 7: Show room types with total revenue greater than 8000 INR.
SELECT rm.room_type,
    SUM(DATEDIFF(res.check_out, res.check_in) * rm.nightly_rate_inr) AS total_revenue
FROM Rooms rm
INNER JOIN Reservations res ON rm.room_id = res.room_id
WHERE res.booking_status IN ('Checked-In', 'Checked-Out')
GROUP BY rm.room_type
HAVING SUM(DATEDIFF(res.check_out, res.check_in) * rm.nightly_rate_inr) > 8000;

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Check out reservation_id = 1 and mark room_id = 1 as 'Available'.
UPDATE Reservations
SET booking_status = 'Checked-Out', check_out = '2026-12-26'
WHERE reservation_id = 1;

UPDATE Rooms
SET status = 'Available'
WHERE room_id = 1;

-- Task 9: Raise nightly_rate_inr by 5% for 'Deluxe' rooms.
UPDATE Rooms
SET nightly_rate_inr = ROUND(nightly_rate_inr * 1.05)
WHERE room_type = 'Deluxe';

-- Task 10: Delete 'Cancelled' reservations from Reservations.
DELETE FROM Reservations
WHERE booking_status = 'Cancelled';
