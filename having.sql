/*
Dataset: Course_Enrollments

+---------------+----------------+------------+--------------+
| enrollment_id | track_name     | city       | fee_paid_inr |
+---------------+----------------+------------+--------------+
| 101           | Data Science   | Bengaluru  | 25000        |
| 102           | Web Dev        | Mysuru     | 18000        |
| 103           | Data Science   | Bengaluru  | 25000        |
| 104           | Cloud & DevOps | Chennai    | 22000        |
| 105           | Data Science   | Mysuru     | 25000        |
| 106           | Web Dev        | Bengaluru  | 18000        |
| 107           | Cloud & DevOps | Bengaluru  | 22000        |
+---------------+----------------+------------+--------------+
*/

-- 1. Find track_name groups that have more than 2 enrollments.
SELECT track_name, COUNT(*) AS enrollment_count 
FROM Course_Enrollments 
GROUP BY track_name 
HAVING COUNT(*) > 2;

-- 2. Find cities where total fee_paid_inr is at least 50000.
SELECT city, SUM(fee_paid_inr) AS total_fees_inr 
FROM Course_Enrollments 
GROUP BY city 
HAVING SUM(fee_paid_inr) >= 50000;

-- 3. Find track_name groups with an average fee_paid_inr greater than 20000.
SELECT track_name, AVG(fee_paid_inr) AS avg_fee_inr 
FROM Course_Enrollments 
GROUP BY track_name 
HAVING AVG(fee_paid_inr) > 20000;

-- 4. Filter for enrollments from 'Bengaluru' first (using WHERE), then show track_name groups with at least 2 enrollments (using HAVING).
SELECT track_name, COUNT(*) AS blr_enrollments 
FROM Course_Enrollments 
WHERE city = 'Bengaluru' 
GROUP BY track_name 
HAVING COUNT(*) >= 2;

-- 5. Find cities that have strictly fewer than 2 enrollments.
SELECT city, COUNT(*) AS total_students 
FROM Course_Enrollments 
GROUP BY city 
HAVING COUNT(*) < 2;
