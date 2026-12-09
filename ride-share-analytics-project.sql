/*
===============================================================================
PROJECT LEVEL 17: RIDE-SHARE & FARE ANALYTICS DATABASE
===============================================================================
Tables:
  1. Drivers (driver_id, driver_name, vehicle_type, city, rating, is_active)
  2. Riders  (rider_id, rider_name, city, membership_tier)
  3. Trips   (trip_id, driver_id, rider_id, distance_km, duration_mins,
              base_fare_inr, surge_multiplier, trip_status, trip_date)

Sample Data Overview:
  Drivers:
    1 | Suresh Gowda  | Auto  | Bengaluru | 4.8 | 1
    2 | Imran Khan    | Sedan | Bengaluru | 4.9 | 1
    3 | Deepa Nair    | Bike  | Mysuru    | 4.6 | 1
    4 | Karthik Rao   | Sedan | Bengaluru | 4.3 | 0

  Riders:
    201 | Ananya Sharma | Bengaluru | Gold
    202 | Vikram Joshi  | Bengaluru | Standard
    203 | Pooja Hegde   | Mysuru    | Gold
    204 | Nikhil Verma  | Bengaluru | Standard

  Trips:
    1001 | 1 | 201 | 8.5  | 26 | 140 | 1.5 | Completed | 2026-03-10
    1002 | 2 | 202 | 14.2 | 42 | 260 | 1.2 | Completed | 2026-03-10
    1003 | 1 | 204 | 4.0  | 15 | 80  | 1.0 | Completed | 2026-03-11
    1004 | 3 | 203 | 6.5  | 18 | 65  | 1.0 | Completed | 2026-03-11
    1005 | 2 | 201 | 19.0 | 55 | 340 | 1.8 | Completed | 2026-03-12
    1006 | 1 | 202 | 5.2  | 17 | 90  | 1.0 | Cancelled | 2026-03-12
===============================================================================
*/

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create the Drivers, Riders, and Trips tables with appropriate keys and constraints.
CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL,
    city VARCHAR(50) NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    is_active TINYINT NOT NULL DEFAULT 1
);

CREATE TABLE Riders (
    rider_id INT PRIMARY KEY,
    rider_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    membership_tier VARCHAR(20) NOT NULL
);

CREATE TABLE Trips (
    trip_id INT PRIMARY KEY,
    driver_id INT NOT NULL,
    rider_id INT NOT NULL,
    distance_km DECIMAL(5,1) NOT NULL,
    duration_mins INT NOT NULL,
    base_fare_inr DECIMAL(8,2) NOT NULL,
    surge_multiplier DECIMAL(3,1) NOT NULL DEFAULT 1.0,
    trip_status VARCHAR(20) NOT NULL,
    trip_date DATE NOT NULL,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
    FOREIGN KEY (rider_id) REFERENCES Riders(rider_id)
);

-- Task 2: Insert sample records into Drivers, Riders, and Trips.
INSERT INTO Drivers (driver_id, driver_name, vehicle_type, city, rating, is_active) VALUES
(1, 'Suresh Gowda', 'Auto', 'Bengaluru', 4.8, 1),
(2, 'Imran Khan', 'Sedan', 'Bengaluru', 4.9, 1),
(3, 'Deepa Nair', 'Bike', 'Mysuru', 4.6, 1),
(4, 'Karthik Rao', 'Sedan', 'Bengaluru', 4.3, 0);

INSERT INTO Riders (rider_id, rider_name, city, membership_tier) VALUES
(201, 'Ananya Sharma', 'Bengaluru', 'Gold'),
(202, 'Vikram Joshi', 'Bengaluru', 'Standard'),
(203, 'Pooja Hegde', 'Mysuru', 'Gold'),
(204, 'Nikhil Verma', 'Bengaluru', 'Standard');

INSERT INTO Trips (trip_id, driver_id, rider_id, distance_km, duration_mins, base_fare_inr, surge_multiplier, trip_status, trip_date) VALUES
(1001, 1, 201, 8.5, 26, 140.00, 1.5, 'Completed', '2026-03-10'),
(1002, 2, 202, 14.2, 42, 260.00, 1.2, 'Completed', '2026-03-10'),
(1003, 1, 204, 4.0, 15, 80.00, 1.0, 'Completed', '2026-03-11'),
(1004, 3, 203, 6.5, 18, 65.00, 1.0, 'Completed', '2026-03-11'),
(1005, 2, 201, 19.0, 55, 340.00, 1.8, 'Completed', '2026-03-12'),
(1006, 1, 202, 5.2, 17, 90.00, 1.0, 'Cancelled', '2026-03-12');

-- -----------------------------------------------------------------------------
-- PART B: FARE & PERFORMANCE ANALYTICS (JOIN, GROUP BY, HAVING, CASE)
-- -----------------------------------------------------------------------------

-- Task 3: Calculate total_fare_inr (base_fare_inr * surge_multiplier) for every 'Completed' trip along with rider_name and driver_name.
SELECT
    t.trip_id,
    r.rider_name,
    d.driver_name,
    t.distance_km,
    t.base_fare_inr * t.surge_multiplier AS total_fare_inr
FROM Trips t
INNER JOIN Riders r ON t.rider_id = r.rider_id
INNER JOIN Drivers d ON t.driver_id = d.driver_id
WHERE t.trip_status = 'Completed'
ORDER BY total_fare_inr DESC;

-- Task 4: Categorize each trip's surge pricing as 'High Surge' (multiplier >= 1.5), 'Moderate Surge' (1.1 to 1.4), or 'Standard Fare' (1.0).
SELECT
    trip_id,
    surge_multiplier,
    CASE
        WHEN surge_multiplier >= 1.5 THEN 'High Surge'
        WHEN surge_multiplier > 1.0 THEN 'Moderate Surge'
        ELSE 'Standard Fare'
    END AS surge_bucket
FROM Trips;

-- Task 5: Find total revenue generated per driver across 'Completed' trips only (include drivers with 0 completed trips using LEFT JOIN).
SELECT
    d.driver_id,
    d.driver_name,
    d.vehicle_type,
    COALESCE(SUM(t.base_fare_inr * t.surge_multiplier), 0) AS total_revenue_inr
FROM Drivers d
LEFT JOIN Trips t
    ON d.driver_id = t.driver_id
   AND t.trip_status = 'Completed'
GROUP BY d.driver_id, d.driver_name, d.vehicle_type
ORDER BY total_revenue_inr DESC;

-- Task 6: Calculate average speed in km/h ((distance_km / (duration_mins / 60.0))) rounded to 2 decimals for 'Completed' trips.
SELECT
    trip_id,
    distance_km,
    duration_mins,
    ROUND(distance_km / (duration_mins / 60.0), 2) AS avg_speed_kmph
FROM Trips
WHERE trip_status = 'Completed';

-- Task 7: Find riders whose total completed spend (base_fare_inr * surge_multiplier) exceeds 300 INR.
SELECT
    r.rider_id,
    r.rider_name,
    r.membership_tier,
    SUM(t.base_fare_inr * t.surge_multiplier) AS total_spent_inr
FROM Riders r
INNER JOIN Trips t ON r.rider_id = t.rider_id
WHERE t.trip_status = 'Completed'
GROUP BY r.rider_id, r.rider_name, r.membership_tier
HAVING SUM(t.base_fare_inr * t.surge_multiplier) > 300;

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Reactivate driver_id = 4 (set is_active = 1) and bump rating to 4.5.
UPDATE Drivers
SET is_active = 1,
    rating = 4.5
WHERE driver_id = 4;

-- Task 9: Apply a 10% base fare discount (set base_fare_inr = base_fare_inr * 0.90) for 'Gold' tier riders on 'Completed' trips.
UPDATE Trips
SET base_fare_inr = ROUND(base_fare_inr * 0.90, 2)
WHERE trip_status = 'Completed'
  AND rider_id IN (
      SELECT rider_id FROM Riders WHERE membership_tier = 'Gold'
  );

-- Task 10: Delete all 'Cancelled' trips from the Trips table.
DELETE FROM Trips
WHERE trip_status = 'Cancelled';
