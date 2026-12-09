/*
Dataset: Space_Missions

+------------+---------------+--------+-------------+---------------+
| mission_id | mission_name  | agency | launch_year | duration_days |
+------------+---------------+--------+-------------+---------------+
| 1          | Chandrayaan-3 | ISRO   | 2023        | 42            |
| 2          | Apollo 11     | NASA   | 1969        | 8             |
| 3          | Mars Express  | ESA    | 2003        | 7500          |
| 4          | Mangalyaan    | ISRO   | 2013        | 300           |
| 5          | Artemis I     | NASA   | 2022        | 25            |
+------------+---------------+--------+-------------+---------------+
*/

-- 1. Find the mission_name of each mission.
SELECT mission_name FROM Space_Missions;

-- 2. Find the agency responsible for each mission.
SELECT agency FROM Space_Missions;

-- 3. Find the mission_name and launch_year of each mission.
SELECT mission_name, launch_year FROM Space_Missions;

-- 4. Find the mission_name, agency, and duration_days of each mission.
SELECT mission_name, agency, duration_days FROM Space_Missions;

-- 5. Retrieve all columns and rows from the Space_Missions table.
SELECT * FROM Space_Missions;
