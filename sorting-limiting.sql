/*
Dataset: World_Mountains

+-------------+-------------------+-----------+---------------+---------------+
| mountain_id | peak_name         | range     | elevation_m   | first_ascent  |
+-------------+-------------------+-----------+---------------+---------------+
| 1           | Mount Everest     | Himalayas | 8849          | 1953          |
| 2           | K2                | Karakoram | 8611          | 1954          |
| 3           | Kangchenjunga     | Himalayas | 8586          | 1955          |
| 4           | Lhotse            | Himalayas | 8516          | 1956          |
| 5           | Nanga Parbat      | Himalayas | 8126          | 1953          |
| 6           | Broad Peak        | Karakoram | 8051          | 1957          |
+-------------+-------------------+-----------+---------------+---------------+
*/

-- 1. List all unique mountain ranges in alphabetical order (use DISTINCT and ORDER BY).
SELECT DISTINCT range FROM World_Mountains 
ORDER BY range ASC;

-- 2. Find the top 3 highest mountains by elevation_m (highest to lowest).
SELECT * FROM World_Mountains 
ORDER BY elevation_m DESC 
LIMIT 3;

-- 3. Find the 2nd and 3rd highest mountains only (use ORDER BY, LIMIT, and OFFSET).
SELECT * FROM World_Mountains 
ORDER BY elevation_m DESC 
LIMIT 2 OFFSET 1;

-- 4. Find all mountains in the 'Himalayas' ordered by first_ascent from oldest to newest.
SELECT * FROM World_Mountains 
WHERE range = 'Himalayas' 
ORDER BY first_ascent ASC;

-- 5. Find the peak_name and elevation_m of the lowest mountain in the table.
SELECT peak_name, elevation_m FROM World_Mountains 
ORDER BY elevation_m ASC 
LIMIT 1;
