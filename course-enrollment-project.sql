/* ===============================================================================
   PROJECT LEVEL 21: ONLINE COURSE & LEARNING PLATFORM
   ===============================================================================
   Tables:
   1. Courses     (course_id, title, instructor_name, category, price_inr, seat_limit)
   2. Enrollments (enrollment_id, course_id, student_name, enrolled_date, progress_pct, status)

   Sample Data Overview:
   Courses:
   1 | SQL Mastery Bootcamp   | Kavita Joshi  | Data       | 1999 | 100
   2 | Python for Analysts    | Arjun Verma   | Programming| 2499 | 80
   3 | UI/UX Design Systems   | Neha Kulkarni | Design     | 1799 | 60
   4 | Cloud Basics AWS       | Rohan Nair    | DevOps     | 2999 | 50

   Enrollments:
   1 | 1 | Ananya Rao    | 2026-11-10 | 100 | Completed
   2 | 1 | Vikram Menon  | 2026-12-01 | 65  | Active
   3 | 2 | Priya Desai   | 2026-12-05 | 40  | Active
   4 | 3 | Siddharth Iyer| 2026-11-20 | 10  | Refunded
   5 | 2 | Diya Sharma   | 2026-12-15 | 0   | Cancelled
   =============================================================================== */

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Courses and Enrollments tables with primary and foreign keys.
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    instructor_name VARCHAR(100) NOT NULL,
    category VARCHAR(40) NOT NULL,
    price_inr INT NOT NULL,
    seat_limit INT NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    course_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    enrolled_date DATE NOT NULL,
    progress_pct INT NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Task 2: Insert sample courses and enrollments.
INSERT INTO Courses (course_id, title, instructor_name, category, price_inr, seat_limit) VALUES
(1, 'SQL Mastery Bootcamp', 'Kavita Joshi', 'Data', 1999, 100),
(2, 'Python for Analysts', 'Arjun Verma', 'Programming', 2499, 80),
(3, 'UI/UX Design Systems', 'Neha Kulkarni', 'Design', 1799, 60),
(4, 'Cloud Basics AWS', 'Rohan Nair', 'DevOps', 2999, 50);

INSERT INTO Enrollments (enrollment_id, course_id, student_name, enrolled_date, progress_pct, status) VALUES
(1, 1, 'Ananya Rao', '2026-11-10', 100, 'Completed'),
(2, 1, 'Vikram Menon', '2026-12-01', 65, 'Active'),
(3, 2, 'Priya Desai', '2026-12-05', 40, 'Active'),
(4, 3, 'Siddharth Iyer', '2026-11-20', 10, 'Refunded'),
(5, 2, 'Diya Sharma', '2026-12-15', 0, 'Cancelled');

-- -----------------------------------------------------------------------------
-- PART B: ANALYTICAL & ENROLLMENT QUERIES (JOIN, GROUP BY, HAVING, CASE, COALESCE)
-- -----------------------------------------------------------------------------

-- Task 3: List active/completed enrollments with student_name, course title, instructor, and progress.
SELECT e.student_name, c.title, c.instructor_name, e.progress_pct, e.status
FROM Enrollments e
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE e.status IN ('Active', 'Completed')
ORDER BY e.progress_pct DESC;

-- Task 4: Classify learner progress using CASE.
SELECT enrollment_id, student_name, progress_pct,
    CASE
        WHEN progress_pct = 100 THEN 'Completed'
        WHEN progress_pct >= 50 THEN 'On Track'
        ELSE 'Needs Nudges'
    END AS learning_tier
FROM Enrollments
WHERE status NOT IN ('Cancelled', 'Refunded');

-- Task 5: Find courses that currently have zero enrollments (using LEFT JOIN).
SELECT c.course_id, c.title, c.instructor_name
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- Task 6: Calculate earned revenue per course (exclude 'Cancelled' and 'Refunded', include 0 via COALESCE).
SELECT c.title, c.category,
    COALESCE(SUM(CASE WHEN e.status IN ('Active', 'Completed') THEN c.price_inr ELSE 0 END), 0) AS earned_revenue
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title, c.category
ORDER BY earned_revenue DESC;

-- Task 7: Show courses with at least 2 non-cancelled/non-refunded enrollments.
SELECT c.title, COUNT(e.enrollment_id) AS active_learners
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
WHERE e.status IN ('Active', 'Completed')
GROUP BY c.course_id, c.title
HAVING COUNT(e.enrollment_id) >= 2;

-- -----------------------------------------------------------------------------
-- PART C: OPERATIONAL MUTATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Mark enrollment_id = 2 as 'Completed' with 100% progress.
UPDATE Enrollments
SET progress_pct = 100, status = 'Completed'
WHERE enrollment_id = 2;

-- Task 9: Increase seat_limit by 25 for 'Cloud Basics AWS' (course_id = 4).
UPDATE Courses
SET seat_limit = seat_limit + 25
WHERE course_id = 4;

-- Task 10: Remove 'Cancelled' and 'Refunded' enrollment records.
DELETE FROM Enrollments
WHERE status IN ('Cancelled', 'Refunded');
