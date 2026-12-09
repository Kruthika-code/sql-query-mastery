/*
Dataset: Student_Scores

+------------+--------------+---------+-------------+
| student_id | student_name | subject | score_pct   |
+------------+--------------+---------+-------------+
| 1          | Aarav        | SQL     | 92          |
| 2          | Diya         | SQL     | 78          |
| 3          | Rohan        | Python  | 64          |
| 4          | Ananya       | Python  | 88          |
| 5          | Vikram       | SQL     | 45          |
+------------+--------------+---------+-------------+
*/

-- 1. Assign a grade ('A' for greater than or equal to 85, 'B' for 70-84, 'C' for 50-69, 'Fail' otherwise) for each student.
SELECT student_name, subject, score_pct,
CASE
    WHEN score_pct >= 85 THEN 'A'
    WHEN score_pct >= 70 THEN 'B'
    WHEN score_pct >= 50 THEN 'C'
    ELSE 'Fail'
END AS grade
FROM Student_Scores;

-- 2. Label each row as 'Pass' (score_pct greater than or equal to 50) or 'Needs Retake' (below 50).
SELECT student_name, score_pct,
CASE
    WHEN score_pct >= 50 THEN 'Pass'
    ELSE 'Needs Retake'
END AS status
FROM Student_Scores;

-- 3. Count how many students scored 80 or above vs. below 80 using conditional aggregation.
SELECT
    SUM(CASE WHEN score_pct >= 80 THEN 1 ELSE 0 END) AS high_scorers,
    SUM(CASE WHEN score_pct < 80 THEN 1 ELSE 0 END) AS others
FROM Student_Scores;

-- 4. Calculate bonus points: +10 for 'SQL' students scoring above 85, +5 for 'Python' students scoring above 80, otherwise 0.
SELECT student_name, subject, score_pct,
CASE
    WHEN subject = 'SQL' AND score_pct > 85 THEN 10
    WHEN subject = 'Python' AND score_pct > 80 THEN 5
    ELSE 0
END AS bonus_points
FROM Student_Scores;

-- 5. Show student_name and an adjusted_score column that adds 5 marks to 'SQL' scores and keeps other subjects unchanged.
SELECT student_name, subject, score_pct,
CASE
    WHEN subject = 'SQL' THEN score_pct + 5
    ELSE score_pct
END AS adjusted_score
FROM Student_Scores;
