/*
Dataset: Domestic_Flights & International_Flights

+-----------+-------------+-------------+----------+
| flight_id | origin      | destination | fare_inr |
+-----------+-------------+-------------+----------+
| 101       | Bengaluru   | Delhi       | 5800     |
| 102       | Mumbai      | Chennai     | 4600     |
| 103       | Bengaluru   | Hyderabad   | 3900     |
+-----------+-------------+-------------+----------+

+-----------+-------------+-------------+----------+
| flight_id | origin      | destination | fare_inr |
+-----------+-------------+-------------+----------+
| 201       | Bengaluru   | Singapore   | 18500    |
| 202       | Mumbai      | Dubai       | 14200    |
| 203       | Delhi       | London      | 46000    |
+-----------+-------------+-------------+----------+
*/

-- 1. Combine all origin cities from Domestic_Flights and International_Flights without duplicates.
SELECT origin FROM Domestic_Flights
UNION
SELECT origin FROM International_Flights;

-- 2. Combine all origin cities from both tables INCLUDING duplicates (use UNION ALL).
SELECT origin FROM Domestic_Flights
UNION ALL
SELECT origin FROM International_Flights;

-- 3. List all flight_id and destination pairs from both tables using UNION.
SELECT flight_id, destination FROM Domestic_Flights
UNION
SELECT flight_id, destination FROM International_Flights;

-- 4. Find all flights (flight_id, destination, fare_inr) from both tables with fare_inr less than 20000, sorted by fare_inr from lowest to highest.
SELECT flight_id, destination, fare_inr FROM Domestic_Flights
WHERE fare_inr < 20000
UNION ALL
SELECT flight_id, destination, fare_inr FROM International_Flights
WHERE fare_inr < 20000
ORDER BY fare_inr ASC;

-- 5. Combine all origin cities from Domestic_Flights and all destination cities from International_Flights into a single list of unique cities.
SELECT origin AS city FROM Domestic_Flights
UNION
SELECT destination AS city FROM International_Flights;
