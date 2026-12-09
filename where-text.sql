/*
Dataset: Tech_Startups

+------------+-------------------+-------------+--------------+---------------+
| startup_id | name              | founder     | city         | valuation_m   |
+------------+-------------------+-------------+--------------+---------------+
| 1          | Razorpay          | Harshil     | Bengaluru    | 7500          |
| 2          | Zepto             | Aadit       | Mumbai       | 5000          |
| 3          | Zerodha           | Nithin      | Bengaluru    | 3600          |
| 4          | Zomato            | Deepinder   | Gurugram     | 18000         |
| 5          | Postman           | Abhinav     | Bengaluru    | 5600          |
| 6          | Freshworks        | Girish      | Chennai      | 4200          |
+------------+-------------------+-------------+--------------+---------------+
*/

-- 1. Find all startups based in 'Bengaluru'.
SELECT * FROM Tech_Startups 
WHERE city = 'Bengaluru';

-- 2. Find all startups whose name starts with the letter 'Z'.
SELECT * FROM Tech_Startups 
WHERE name LIKE 'Z%';

-- 3. Find all startups whose name does NOT start with 'Z'.
SELECT * FROM Tech_Startups 
WHERE name NOT LIKE 'Z%';

-- 4. Find all startups located in either 'Mumbai' or 'Chennai' (use IN).
SELECT * FROM Tech_Startups 
WHERE city IN ('Mumbai', 'Chennai');

-- 5. Find the name and founder of startups whose name contains the letters 'ma' anywhere.
SELECT name, founder FROM Tech_Startups 
WHERE name LIKE '%ma%';
