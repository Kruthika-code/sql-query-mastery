/*
Dataset: Online_Courses

+-----------+--------------------+---------------+-------------+---------------+
| course_id | course_title       | category      | price_inr   | enrolled_cnt  |
+-----------+--------------------+---------------+-------------+---------------+
| 1         | Python for Data    | Programming   | 1499        | 1200          |
| 2         | SQL Fundamentals   | Databases     | 999         | 1850          |
| 3         | ML Foundations     | AI & ML       | 2499        | 940           |
| 4         | Power BI Visuals   | Analytics     | 1299        | 760           |
| 5         | Cloud Essentials   | Cloud         | 1999        | 610           |
+-----------+--------------------+---------------+-------------+---------------+
*/

-- 1. List each course_title along with its estimated gross revenue (price_inr * enrolled_cnt) aliased as gross_revenue_inr.
SELECT course_title, price_inr * enrolled_cnt AS gross_revenue_inr 
FROM Online_Courses;

-- 2. Calculate a 20% discounted price (price_inr * 0.80) for each course and display it alongside course_title as discounted_price_inr.
SELECT course_title, price_inr * 0.80 AS discounted_price_inr 
FROM Online_Courses;

-- 3. Find the total potential revenue if every course had 500 additional enrollments ((enrolled_cnt + 500) * price_inr) aliased as projected_revenue_inr.
SELECT course_title, (enrolled_cnt + 500) * price_inr AS projected_revenue_inr 
FROM Online_Courses;

-- 4. Show course_title, category, and a column tax_amount_inr calculated as 18% GST (price_inr * 0.18).
SELECT course_title, category, price_inr * 0.18 AS tax_amount_inr 
FROM Online_Courses;

-- 5. Find the course_title and gross_revenue_inr for courses where gross_revenue_inr exceeds 1500000 (15 lakh).
SELECT course_title, price_inr * enrolled_cnt AS gross_revenue_inr 
FROM Online_Courses
WHERE price_inr * enrolled_cnt > 1500000;
