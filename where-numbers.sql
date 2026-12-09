/*
Dataset: Electric_Vehicles

+-------+--------------------+--------------+--------------+-----------+----------+
| ev_id | model              | manufacturer | release_year | range_km  | price_cr |
+-------+--------------------+--------------+--------------+-----------+----------+
| 1     | Nexon EV           | Tata         | 2020         | 465       | 0.15     |
| 2     | Model 3            | Tesla        | 2017         | 576       | 0.45     |
| 3     | Ioniq 5            | Hyundai      | 2021         | 631       | 0.46     |
| 4     | XUV400             | Mahindra     | 2023         | 456       | 0.16     |
| 5     | Seal               | BYD          | 2022         | 650       | 0.41     |
| 6     | Taycan             | Porsche      | 2019         | 503       | 1.89     |
+-------+--------------------+--------------+--------------+-----------+----------+
*/

-- 1. Find the vehicle with an ev_id of 4.
SELECT * FROM Electric_Vehicles 
WHERE ev_id = 4;

-- 2. Find all vehicles released between 2020 and 2023 (inclusive).
SELECT * FROM Electric_Vehicles 
WHERE release_year BETWEEN 2020 AND 2023;

-- 3. Find all vehicles NOT released between 2020 and 2023.
SELECT * FROM Electric_Vehicles 
WHERE release_year NOT BETWEEN 2020 AND 2023;

-- 4. Find the model and range_km for vehicles with a range_km greater than 500.
SELECT model, range_km FROM Electric_Vehicles 
WHERE range_km > 500;

-- 5. Find the first 3 vehicles listed in the table (use LIMIT).
SELECT * FROM Electric_Vehicles 
LIMIT 3;
