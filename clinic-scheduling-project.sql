/*
===============================================================================
PROJECT LEVEL 19: CLINIC & APPOINTMENT SCHEDULING SYSTEM
===============================================================================
Tables:
  1. Doctors      (doctor_id, doctor_name, specialization, consultation_fee_inr,
                   is_available)
  2. Patients     (patient_id, patient_name, age, city, blood_group)
  3. Appointments (appt_id, doctor_id, patient_id, appt_date, appt_slot,
                   appt_status, notes)

Sample Data Overview:
  Doctors:
    1 | Dr. Arvind Kulkarni | General Physician | 500.00  | 1
    2 | Dr. Sneha Deshmukh  | Dermatologist    | 800.00  | 1
    3 | Dr. Rajeshwar Rao   | Cardiologist      | 1200.00 | 1
    4 | Dr. Priya Menon     | Pediatrician      | 600.00  | 0

  Patients:
    301 | Aditi Hegde   | 28 | Bengaluru | O+
    302 | Varun Shetty  | 45 | Mysuru    | A+
    303 | Neha Kulkarni | 19 | Bengaluru | B+
    304 | Karthik Gowda | 54 | Hubballi  | AB+

  Appointments:
    9001 | 1 | 301 | 2026-03-18 | 10:00 | Completed | Routine checkup
    9002 | 2 | 303 | 2026-03-18 | 11:30 | Completed | Skin allergy
    9003 | 3 | 302 | 2026-03-19 | 09:30 | Scheduled | BP follow-up
    9004 | 1 | 304 | 2026-03-19 | 16:00 | Cancelled | Patient rescheduling
    9005 | 2 | 301 | 2026-03-20 | 12:00 | Scheduled | Follow-up visit
    9006 | 3 | 304 | 2026-03-20 | 10:30 | Completed | ECG review
===============================================================================
*/

-- -----------------------------------------------------------------------------
-- PART A: SCHEMA CREATION & SEEDING (CREATE TABLE + INSERT)
-- -----------------------------------------------------------------------------

-- Task 1: Create Doctors, Patients, and Appointments tables with primary and foreign keys.
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(60) NOT NULL,
    consultation_fee_inr DECIMAL(8,2) NOT NULL,
    is_available TINYINT NOT NULL DEFAULT 1
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    city VARCHAR(50) NOT NULL,
    blood_group VARCHAR(5) NOT NULL
);

CREATE TABLE Appointments (
    appt_id INT PRIMARY KEY,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appt_date DATE NOT NULL,
    appt_slot VARCHAR(10) NOT NULL,
    appt_status VARCHAR(20) NOT NULL,
    notes VARCHAR(200),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- Task 2: Insert sample records into Doctors, Patients, and Appointments.
INSERT INTO Doctors (doctor_id, doctor_name, specialization, consultation_fee_inr, is_available) VALUES
(1, 'Dr. Arvind Kulkarni', 'General Physician', 500.00, 1),
(2, 'Dr. Sneha Deshmukh', 'Dermatologist', 800.00, 1),
(3, 'Dr. Rajeshwar Rao', 'Cardiologist', 1200.00, 1),
(4, 'Dr. Priya Menon', 'Pediatrician', 600.00, 0);

INSERT INTO Patients (patient_id, patient_name, age, city, blood_group) VALUES
(301, 'Aditi Hegde', 28, 'Bengaluru', 'O+'),
(302, 'Varun Shetty', 45, 'Mysuru', 'A+'),
(303, 'Neha Kulkarni', 19, 'Bengaluru', 'B+'),
(304, 'Karthik Gowda', 54, 'Hubballi', 'AB+');

INSERT INTO Appointments (appt_id, doctor_id, patient_id, appt_date, appt_slot, appt_status, notes) VALUES
(9001, 1, 301, '2026-03-18', '10:00', 'Completed', 'Routine checkup'),
(9002, 2, 303, '2026-03-18', '11:30', 'Completed', 'Skin allergy'),
(9003, 3, 302, '2026-03-19', '09:30', 'Scheduled', 'BP follow-up'),
(9004, 1, 304, '2026-03-19', '16:00', 'Cancelled', 'Patient rescheduling'),
(9005, 2, 301, '2026-03-20', '12:00', 'Scheduled', 'Follow-up visit'),
(9006, 3, 304, '2026-03-20', '10:30', 'Completed', 'ECG review');

-- -----------------------------------------------------------------------------
-- PART B: SCHEDULING & CONSULTATION ANALYTICS (JOIN, GROUP BY, CASE)
-- -----------------------------------------------------------------------------

-- Task 3: List all 'Scheduled' appointments with appt_date, appt_slot, patient_name, doctor_name, and specialization.
SELECT
    a.appt_id,
    a.appt_date,
    a.appt_slot,
    p.patient_name,
    d.doctor_name,
    d.specialization
FROM Appointments a
INNER JOIN Patients p ON a.patient_id = p.patient_id
INNER JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.appt_status = 'Scheduled'
ORDER BY a.appt_date ASC, a.appt_slot ASC;

-- Task 4: Calculate total earned consultation fees per doctor across 'Completed' appointments only (include doctors with 0 completed visits).
SELECT
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    COALESCE(SUM(d.consultation_fee_inr), 0) AS earned_fees_inr
FROM Doctors d
LEFT JOIN Appointments a
    ON d.doctor_id = a.doctor_id
   AND a.appt_status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name, d.specialization
ORDER BY earned_fees_inr DESC;

-- Task 5: Categorize patients into age groups ('Youth (<25)', 'Adult (25-49)', 'Senior (50+)') alongside their city.
SELECT
    patient_id,
    patient_name,
    age,
    city,
    CASE
        WHEN age < 25 THEN 'Youth (<25)'
        WHEN age BETWEEN 25 AND 49 THEN 'Adult (25-49)'
        ELSE 'Senior (50+)'
    END AS age_group
FROM Patients
ORDER BY age ASC;

-- Task 6: Count total appointments per appt_status across the clinic.
SELECT
    appt_status,
    COUNT(*) AS appt_count
FROM Appointments
GROUP BY appt_status
ORDER BY appt_count DESC;

-- Task 7: Find patients who have booked more than 1 appointment (across any status).
SELECT
    p.patient_id,
    p.patient_name,
    p.city,
    COUNT(a.appt_id) AS total_bookings
FROM Patients p
INNER JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name, p.city
HAVING COUNT(a.appt_id) > 1;

-- -----------------------------------------------------------------------------
-- PART C: SCHEDULE & CLINIC OPERATIONS (UPDATE & DELETE)
-- -----------------------------------------------------------------------------

-- Task 8: Mark appointment appt_id = 9003 as 'Completed' and append 'Vitals recorded' to notes.
UPDATE Appointments
SET appt_status = 'Completed',
    notes = CONCAT(notes, ' - Vitals recorded')
WHERE appt_id = 9003;

-- Task 9: Increase consultation_fee_inr by 100.00 for 'Cardiologist' doctors.
UPDATE Doctors
SET consultation_fee_inr = consultation_fee_inr + 100.00
WHERE specialization = 'Cardiologist';

-- Task 10: Delete all 'Cancelled' appointments from Appointments.
DELETE FROM Appointments
WHERE appt_status = 'Cancelled';
