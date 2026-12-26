/* ===============================================================================
   PROJECT LEVEL 19: MOVIE THEATER & TICKET BOOKING SYSTEM
   ===============================================================================
   Tables:
   1. Shows    (show_id, movie_title, screen_name, format_type, total_seats, booked_seats)
   2. Bookings (booking_id, show_id, customer_name, seat_count, show_slot, status, ticket_price_inr)

   Sample Data Overview:
   Shows:
   1 | Dune: Messiah      | Audi 1 | IMAX    | 120 | 108
   2 | Midnight Heist     | Audi 2 | 2D      | 80  | 80
   3 | Lanterns of Kyoto  | Audi 3 | Dolby   | 60  | 34
   4 | Starlight Express  | Audi 4 | 3D      | 100 | 0

   Bookings:
   1 | 1 | Aditya Kulkarni | 2 | Evening | Confirmed | 550
   2 | 2 | Nisha Verma     | 4 | Matinee | Paid      | 250
   3 | 3 | Rahul Shetty    | 3 | Night   | Paid      | 420
   4 | 1 | Kavya Nair      | 2 | Matinee | Refunded  | 380
   5 | 2 | Devika Menon    | 1 | Evening | Cancelled | 320
   =============================================================================== */

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Shows and Bookings tables with primary and foreign keys.
CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_title VARCHAR(120) NOT NULL,
    screen_name VARCHAR(40) NOT NULL,
    format_type VARCHAR(20) NOT NULL,
    total_seats INT NOT NULL,
    booked_seats INT NOT NULL DEFAULT 0
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    show_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    seat_count INT NOT NULL,
    show_slot VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL,
    ticket_price_inr INT NOT NULL,
    FOREIGN KEY (show_id) REFERENCES Shows(show_id)
);

-- Task 2: Insert sample shows and bookings.
INSERT INTO Shows (show_id, movie_title, screen_name, format_type, total_seats, booked_seats) VALUES
(1, 'Dune: Messiah', 'Audi 1', 'IMAX', 120, 108),
(2, 'Midnight Heist', 'Audi 2', '2D', 80, 80),
(3, 'Lanterns of Kyoto', 'Audi 3', 'Dolby', 60, 34),
(4, 'Starlight Express', 'Audi 4', '3D', 100, 0);

INSERT INTO Bookings (booking_id, show_id, customer_name, seat_count, show_slot, status, ticket_price_inr) VALUES
(1, 1, 'Aditya Kulkarni', 2, 'Evening', 'Confirmed', 550),
(2, 2, 'Nisha Verma', 4, 'Matinee', 'Paid', 250),
(3, 3, 'Rahul Shetty', 3, 'Night', 'Paid', 420),
(4, 1, 'Kavya Nair', 2, 'Matinee', 'Refunded', 380),
(5, 2, 'Devika Menon', 1, 'Evening', 'Cancelled', 320);

-- -----------------------------------------------------------------------------
-- PART B: ANALYTICAL & BOOKING QUERIES (JOIN, GROUP BY, HAVING, CASE, COALESCE)
-- -----------------------------------------------------------------------------

-- Task 3: List active ('Confirmed' or 'Paid') bookings with movie_title, screen_name, and booking_total.
SELECT b.booking_id, b.customer_name, s.movie_title, s.screen_name,
    (b.seat_count * b.ticket_price_inr) AS booking_total
FROM Bookings b
INNER JOIN Shows s ON b.show_id = s.show_id
WHERE b.status IN ('Confirmed', 'Paid')
ORDER BY booking_total DESC;

-- Task 4: Label each show's occupancy tier ('Sold Out', 'Filling Fast', or 'Open').
SELECT show_id, movie_title, total_seats, booked_seats,
    CASE
        WHEN booked_seats >= total_seats THEN 'Sold Out'
        WHEN booked_seats * 100 / total_seats >= 75 THEN 'Filling Fast'
        ELSE 'Open'
    END AS occupancy_status
FROM Shows;

-- Task 5: Find shows that currently have zero bookings in the Bookings table.
SELECT s.show_id, s.movie_title, s.screen_name
FROM Shows s
LEFT JOIN Bookings b ON s.show_id = b.show_id
WHERE b.booking_id IS NULL;

-- Task 6: Calculate realized revenue per show (include 0 for shows with no paid/confirmed bookings).
SELECT s.movie_title, s.format_type,
    COALESCE(SUM(CASE WHEN b.status IN ('Confirmed', 'Paid') THEN b.seat_count * b.ticket_price_inr ELSE 0 END), 0) AS realized_revenue
FROM Shows s
LEFT JOIN Bookings b ON s.show_id = b.show_id
GROUP BY s.show_id, s.movie_title, s.format_type
ORDER BY realized_revenue DESC;

-- Task 7: Show shows whose total booked seats across active bookings are at least 3.
SELECT s.movie_title, SUM(b.seat_count) AS active_seats
FROM Shows s
INNER JOIN Bookings b ON s.show_id = b.show_id
WHERE b.status IN ('Confirmed', 'Paid')
GROUP BY s.show_id, s.movie_title
HAVING SUM(b.seat_count) >= 3;

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Mark booking_id = 1 as 'Paid'.
UPDATE Bookings
SET status = 'Paid'
WHERE booking_id = 1;

-- Task 9: Add 20 extra seats to 'Starlight Express' (show_id = 4).
UPDATE Shows
SET total_seats = total_seats + 20
WHERE show_id = 4;

-- Task 10: Remove 'Cancelled' and 'Refunded' booking rows from Bookings.
DELETE FROM Bookings
WHERE status IN ('Cancelled', 'Refunded');
