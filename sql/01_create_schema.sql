-- MySQL 8.0+ starter schema
-- Load the anonymized CSV into this table using MySQL Workbench's Table Data Import Wizard.
CREATE DATABASE IF NOT EXISTS healthcare_analytics;
USE healthcare_analytics;

CREATE TABLE IF NOT EXISTS patient_admissions (
    patient_id VARCHAR(20) PRIMARY KEY,
    age INT,
    gender VARCHAR(20),
    blood_type VARCHAR(5),
    medical_condition VARCHAR(80),
    date_of_admission DATE,
    doctor VARCHAR(150),
    hospital VARCHAR(200),
    insurance_provider VARCHAR(80),
    billing_amount DECIMAL(12, 2),
    room_number INT,
    admission_type VARCHAR(30),
    discharge_date DATE,
    medication VARCHAR(80),
    test_results VARCHAR(30)
);

-- After import, validate:
SELECT COUNT(*) AS total_rows FROM patient_admissions;
SELECT COUNT(*) AS missing_admission_dates
FROM patient_admissions
WHERE date_of_admission IS NULL;
