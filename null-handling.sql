/*
Dataset: Employees

+--------+--------------+------------+------------+------------+
| emp_id | emp_name     | department | manager_id | bonus_inr  |
+--------+--------------+------------+------------+------------+
| 1      | Kavya        | Data       | NULL       | 25000      |
| 2      | Siddharth    | Data       | 1          | NULL       |
| 3      | Pooja        | Product    | 1          | 18000      |
| 4      | Aditya       | NULL       | 3          | NULL       |
| 5      | Niharika     | Product    | 3          | 15000      |
+--------+--------------+------------+------------+------------+
*/
-- 1. Find all employees who do NOT have a manager (manager_id is NULL).
SELECT * FROM Employees 
WHERE manager_id IS NULL;

-- 2. Find all employees who have an assigned department (department is NOT NULL).
SELECT * FROM Employees 
WHERE department IS NOT NULL;

-- 3. List each employee's emp_name and bonus_inr, replacing NULL bonuses with 0 using COALESCE.
SELECT emp_name, COALESCE(bonus_inr, 0) AS bonus_inr 
FROM Employees;

-- 4. Find all employees whose department is missing (NULL) OR whose bonus_inr is missing (NULL).
SELECT * FROM Employees 
WHERE department IS NULL OR bonus_inr IS NULL;

-- 5. Find the emp_name and department of employees who have a manager AND a non-null bonus_inr.
SELECT emp_name, department 
FROM Employees 
WHERE manager_id IS NOT NULL AND bonus_inr IS NOT NULL;
