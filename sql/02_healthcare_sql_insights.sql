
-- ============================================================
-- HEALTHCARE OPERATIONS ANALYTICS
-- SQL BUSINESS ANALYSIS
-- MySQL Version: 8.0+
-- Database: healthcare_analytics
-- Table: patient_admissions
-- ============================================================

USE healthcare_analytics;


-- ============================================================
-- 1. DATA QUALITY CHECKS
-- ============================================================

-- 1.1 Total number of records
-- Insight: Checks how many admission records are available.

SELECT
    COUNT(*) AS total_admission_records
FROM patient_admissions;


-- 1.2 NULL values in every column
-- Insight: Identifies missing values in the dataset.

SELECT 'patient_id' AS column_name,
       SUM(patient_id IS NULL) AS null_count
FROM patient_admissions

UNION ALL

SELECT 'age', SUM(age IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'gender', SUM(gender IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'blood_type', SUM(blood_type IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'medical_condition', SUM(medical_condition IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'date_of_admission', SUM(date_of_admission IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'doctor', SUM(doctor IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'hospital', SUM(hospital IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'insurance_provider', SUM(insurance_provider IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'billing_amount', SUM(billing_amount IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'room_number', SUM(room_number IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'admission_type', SUM(admission_type IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'discharge_date', SUM(discharge_date IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'medication', SUM(medication IS NULL)
FROM patient_admissions

UNION ALL

SELECT 'test_results', SUM(test_results IS NULL)
FROM patient_admissions;


-- 1.3 Duplicate patient IDs
-- Insight: Checks whether patient identifiers appear more than once.
-- Note: The PRIMARY KEY should prevent duplicates.

SELECT
    patient_id,
    COUNT(*) AS duplicate_count
FROM patient_admissions
GROUP BY patient_id
HAVING COUNT(*) > 1;


-- 1.4 Discharge date before admission date
-- Insight: Identifies invalid admission and discharge date combinations.

SELECT
    patient_id,
    date_of_admission,
    discharge_date,
    DATEDIFF(discharge_date, date_of_admission) AS length_of_stay
FROM patient_admissions
WHERE discharge_date < date_of_admission;


-- 1.5 Negative and zero billing amounts
-- Insight: Identifies unusual billing records requiring investigation.

SELECT
    SUM(CASE WHEN billing_amount < 0 THEN 1 ELSE 0 END)
        AS negative_billing_records,

    SUM(CASE WHEN billing_amount = 0 THEN 1 ELSE 0 END)
        AS zero_billing_records,

    SUM(CASE WHEN billing_amount > 0 THEN 1 ELSE 0 END)
        AS positive_billing_records

FROM patient_admissions;


-- 1.6 Age outliers
-- Insight: Identifies unrealistic patient ages.

SELECT
    patient_id,
    age
FROM patient_admissions
WHERE age < 0
   OR age > 120
ORDER BY age;


-- ============================================================
-- 2. PATIENT DEMOGRAPHICS
-- ============================================================

-- 2.1 Age-group distribution
-- Insight: Identifies which age groups account for the most admissions.
-- Ages above 120 and missing ages are classified as Unknown.

SELECT
    CASE
        WHEN age BETWEEN 0 AND 17 THEN '0-17'
        WHEN age BETWEEN 18 AND 35 THEN '18-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        WHEN age BETWEEN 51 AND 64 THEN '51-64'
        WHEN age BETWEEN 65 AND 120 THEN '65+'
        ELSE 'Unknown'
    END AS age_group,

    COUNT(*) AS total_admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM patient_admissions),
        2
    ) AS admission_percentage

FROM patient_admissions
GROUP BY age_group
ORDER BY total_admissions DESC;


-- 2.2 Gender distribution
-- Insight: Shows the number and percentage of admissions by gender.

SELECT
    COALESCE(gender, 'Unknown') AS gender,

    COUNT(*) AS total_admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM patient_admissions),
        2
    ) AS percentage

FROM patient_admissions
GROUP BY COALESCE(gender, 'Unknown')
ORDER BY total_admissions DESC;


-- 2.3 Blood-type distribution
-- Insight: Identifies the distribution of blood types among admissions.

SELECT
    COALESCE(blood_type, 'Unknown') AS blood_type,

    COUNT(*) AS total_admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM patient_admissions),
        2
    ) AS percentage

FROM patient_admissions
GROUP BY COALESCE(blood_type, 'Unknown')
ORDER BY total_admissions DESC;


-- ============================================================
-- 3. MEDICAL CONDITIONS
-- ============================================================

-- 3.1 Admission count by medical condition
-- Insight: Identifies the most frequently recorded medical conditions.

SELECT
    medical_condition,

    COUNT(*) AS total_admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM patient_admissions),
        2
    ) AS admission_percentage

FROM patient_admissions
GROUP BY medical_condition
ORDER BY total_admissions DESC;


-- 3.2 Average length of stay and billing by condition
-- Insight: Compares patient stay duration and average positive billing.

SELECT
    medical_condition,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_length_of_stay,

    ROUND(
        AVG(
            CASE
                WHEN billing_amount > 0
                THEN billing_amount
            END
        ),
        2
    ) AS average_billing

FROM patient_admissions
GROUP BY medical_condition
ORDER BY average_length_of_stay DESC;


-- 3.3 Top medical condition in each age group
-- Insight: Finds the most common medical condition within each age group.

WITH age_condition AS (

    SELECT
        CASE
            WHEN age BETWEEN 0 AND 17 THEN '0-17'
            WHEN age BETWEEN 18 AND 35 THEN '18-35'
            WHEN age BETWEEN 36 AND 50 THEN '36-50'
            WHEN age BETWEEN 51 AND 64 THEN '51-64'
            WHEN age BETWEEN 65 AND 120 THEN '65+'
            ELSE 'Unknown'
        END AS age_group,

        medical_condition,

        COUNT(*) AS admission_count

    FROM patient_admissions

    GROUP BY age_group, medical_condition

),

ranked_conditions AS (

    SELECT
        age_group,
        medical_condition,
        admission_count,

        RANK() OVER (
            PARTITION BY age_group
            ORDER BY admission_count DESC
        ) AS condition_rank

    FROM age_condition

)

SELECT
    age_group,
    medical_condition,
    admission_count

FROM ranked_conditions
WHERE condition_rank = 1
ORDER BY age_group;


-- ============================================================
-- 4. FINANCIAL ANALYSIS
-- ============================================================

-- 4.1 Total, average, median, minimum and maximum billing
-- Insight: Summarizes positive billing amounts.
-- Median is calculated using ROW_NUMBER because MySQL has no
-- built-in MEDIAN aggregate function.

WITH billing_ranked AS (

    SELECT
        billing_amount,

        ROW_NUMBER() OVER (
            ORDER BY billing_amount
        ) AS row_num,

        COUNT(*) OVER () AS total_rows

    FROM patient_admissions
    WHERE billing_amount > 0

),

median_billing AS (

    SELECT
        AVG(billing_amount) AS median_amount

    FROM billing_ranked

    WHERE row_num IN (
        FLOOR((total_rows + 1) / 2),
        FLOOR((total_rows + 2) / 2)
    )

)

SELECT
    COUNT(*) AS total_billing_records,

    ROUND(SUM(billing_amount), 2) AS total_billing,

    ROUND(AVG(billing_amount), 2) AS average_billing,

    (SELECT ROUND(median_amount, 2)
     FROM median_billing) AS median_billing,

    ROUND(MIN(billing_amount), 2) AS minimum_billing,

    ROUND(MAX(billing_amount), 2) AS maximum_billing

FROM patient_admissions
WHERE billing_amount > 0;


-- 4.2 Positive billed amount by insurance provider
-- Insight: Identifies providers associated with the highest
-- positive billed amounts. This is not confirmed collected revenue.

SELECT
    insurance_provider,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing

FROM patient_admissions
GROUP BY insurance_provider
ORDER BY total_revenue DESC;


-- 4.3 Positive billed amount by hospital
-- Insight: Compares positive billed amounts across hospitals.

SELECT
    hospital,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue

FROM patient_admissions
GROUP BY hospital
ORDER BY total_revenue DESC;


-- 4.4 Positive billed amount by admission type
-- Insight: Compares billing across admission categories.

SELECT
    admission_type,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing

FROM patient_admissions
GROUP BY admission_type
ORDER BY total_revenue DESC;


-- 4.5 Top 10 most expensive admissions
-- Insight: Identifies the ten highest positive billing records.

SELECT
    patient_id,
    medical_condition,
    hospital,
    insurance_provider,
    admission_type,
    billing_amount

FROM patient_admissions

WHERE billing_amount > 0

ORDER BY billing_amount DESC

LIMIT 10;


-- 4.6 Average billing per day of stay by condition
-- Insight: Compares average positive billing per patient stay-day.
-- Same-day stays are excluded because LOS is zero.

SELECT
    medical_condition,

    COUNT(*) AS eligible_admissions,

    ROUND(
        AVG(
            billing_amount /
            NULLIF(
                DATEDIFF(discharge_date, date_of_admission),
                0
            )
        ),
        2
    ) AS average_billing_per_day

FROM patient_admissions

WHERE billing_amount > 0
  AND date_of_admission IS NOT NULL
  AND discharge_date IS NOT NULL
  AND DATEDIFF(discharge_date, date_of_admission) > 0

GROUP BY medical_condition

ORDER BY average_billing_per_day DESC;


-- ============================================================
-- 5. LENGTH OF STAY ANALYSIS
-- ============================================================

-- 5.1 Overall average length of stay
-- Insight: Calculates average, minimum and maximum patient stay.

SELECT
    COUNT(*) AS valid_admissions,

    ROUND(
        AVG(DATEDIFF(discharge_date, date_of_admission)),
        2
    ) AS average_los,

    MIN(DATEDIFF(discharge_date, date_of_admission))
        AS minimum_los,

    MAX(DATEDIFF(discharge_date, date_of_admission))
        AS maximum_los

FROM patient_admissions

WHERE discharge_date >= date_of_admission;


-- 5.2 Length-of-stay distribution
-- Insight: Groups admissions into different stay-duration categories.

WITH los_data AS (

    SELECT
        DATEDIFF(discharge_date, date_of_admission) AS los_days

    FROM patient_admissions

    WHERE discharge_date >= date_of_admission

)

SELECT

    CASE
        WHEN los_days = 0 THEN '0 days'
        WHEN los_days BETWEEN 1 AND 3 THEN '1-3 days'
        WHEN los_days BETWEEN 4 AND 7 THEN '4-7 days'
        WHEN los_days BETWEEN 8 AND 14 THEN '8-14 days'
        ELSE '15+ days'
    END AS los_category,

    COUNT(*) AS total_admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM los_data),
        2
    ) AS percentage

FROM los_data

GROUP BY los_category

ORDER BY total_admissions DESC;


-- 5.3 Average LOS by admission type
-- Insight: Shows which admission category has longer patient stays.

SELECT
    admission_type,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(DATEDIFF(discharge_date, date_of_admission)),
        2
    ) AS average_los

FROM patient_admissions

WHERE discharge_date >= date_of_admission

GROUP BY admission_type

ORDER BY average_los DESC;


-- 5.4 Average LOS by medical condition
-- Insight: Identifies conditions associated with longer hospital stays.

SELECT
    medical_condition,

    ROUND(
        AVG(DATEDIFF(discharge_date, date_of_admission)),
        2
    ) AS average_los

FROM patient_admissions

WHERE discharge_date >= date_of_admission

GROUP BY medical_condition

ORDER BY average_los DESC;


-- 5.5 Average LOS by hospital
-- Insight: Compares patient stay duration across hospitals.

SELECT
    hospital,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(DATEDIFF(discharge_date, date_of_admission)),
        2
    ) AS average_los

FROM patient_admissions

WHERE discharge_date >= date_of_admission

GROUP BY hospital

ORDER BY average_los DESC;


-- ============================================================
-- 6. ADMISSION TRENDS
-- ============================================================

-- 6.1 Monthly admissions and positive billed amount
-- Insight: Shows how admission volume and positive billed amounts
-- change month by month.

SELECT
    YEAR(date_of_admission) AS admission_year,

    MONTH(date_of_admission) AS admission_month,

    DATE_FORMAT(date_of_admission, '%Y-%m') AS month_name,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue

FROM patient_admissions

WHERE date_of_admission IS NOT NULL

GROUP BY
    YEAR(date_of_admission),
    MONTH(date_of_admission)

ORDER BY admission_year, admission_month;


-- 6.2 Yearly admissions and positive billed amount
-- Insight: Identifies annual admission and billing trends.

SELECT
    YEAR(date_of_admission) AS admission_year,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue

FROM patient_admissions

WHERE date_of_admission IS NOT NULL

GROUP BY YEAR(date_of_admission)

ORDER BY admission_year;


-- 6.3 Month-over-month admission growth using LAG()
-- Insight: Compares current observed month with the previous
-- available month. Missing calendar months are not generated.

WITH monthly_data AS (

    SELECT
        DATE_FORMAT(date_of_admission, '%Y-%m-01') AS month_start,

        COUNT(*) AS total_admissions

    FROM patient_admissions

    WHERE date_of_admission IS NOT NULL

    GROUP BY
        YEAR(date_of_admission),
        MONTH(date_of_admission)

),

previous_month AS (

    SELECT
        month_start,
        total_admissions,

        LAG(total_admissions) OVER (
            ORDER BY month_start
        ) AS previous_month_admissions

    FROM monthly_data

)

SELECT
    month_start,

    total_admissions,

    previous_month_admissions,

    total_admissions - previous_month_admissions
        AS admission_change,

    ROUND(
        (total_admissions - previous_month_admissions)
        * 100.0 /
        NULLIF(previous_month_admissions, 0),
        2
    ) AS growth_percentage

FROM previous_month

ORDER BY month_start;


-- 6.4 Rolling 3-month average admissions
-- Insight: Smooths monthly fluctuations using the latest three
-- available monthly observations. Gaps are not filled with zeroes.

WITH monthly_data AS (

    SELECT
        DATE_FORMAT(date_of_admission, '%Y-%m-01') AS month_start,

        COUNT(*) AS total_admissions

    FROM patient_admissions

    WHERE date_of_admission IS NOT NULL

    GROUP BY
        YEAR(date_of_admission),
        MONTH(date_of_admission)

)

SELECT
    month_start,

    total_admissions,

    ROUND(
        AVG(total_admissions) OVER (
            ORDER BY month_start
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS rolling_3_month_average

FROM monthly_data

ORDER BY month_start;


-- 6.5 Admissions by day of week
-- Insight: Identifies days with higher admission volumes.

SELECT
    DAYNAME(date_of_admission) AS day_name,

    DAYOFWEEK(date_of_admission) AS day_number,

    COUNT(*) AS total_admissions

FROM patient_admissions

WHERE date_of_admission IS NOT NULL

GROUP BY
    DAYNAME(date_of_admission),
    DAYOFWEEK(date_of_admission)

ORDER BY day_number;


-- 6.6 Seasonal admission patterns
-- Insight: Compares admissions across broad seasonal categories.
-- These are Northern Hemisphere meteorological seasons.

SELECT

    CASE
        WHEN MONTH(date_of_admission) IN (12, 1, 2)
            THEN 'Winter'

        WHEN MONTH(date_of_admission) IN (3, 4, 5)
            THEN 'Spring'

        WHEN MONTH(date_of_admission) IN (6, 7, 8)
            THEN 'Summer'

        ELSE 'Autumn'
    END AS season,

    COUNT(*) AS total_admissions

FROM patient_admissions

WHERE date_of_admission IS NOT NULL

GROUP BY season

ORDER BY FIELD(
    season,
    'Winter',
    'Spring',
    'Summer',
    'Autumn'
);


-- ============================================================
-- 7. OPERATIONAL PERFORMANCE
-- ============================================================

-- 7.1 Top 10 doctors by admission volume
-- Insight: Identifies doctors with the highest recorded admission counts.
-- Admission volume does not establish doctor quality or performance.

SELECT
    doctor,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_los

FROM patient_admissions

GROUP BY doctor

ORDER BY total_admissions DESC

LIMIT 10;


-- 7.2 Bottom 10 doctors by admission volume
-- Insight: Identifies doctors with the lowest recorded admission counts.
-- Low volume does not necessarily mean poor performance.

SELECT
    doctor,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_los

FROM patient_admissions

GROUP BY doctor

ORDER BY total_admissions ASC, doctor

LIMIT 10;


-- 7.3 Top 10 hospitals by admission volume
-- Insight: Identifies hospitals handling the most admissions.
-- Admission volume alone does not establish hospital quality.

SELECT
    hospital,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_los

FROM patient_admissions

GROUP BY hospital

ORDER BY total_admissions DESC

LIMIT 10;


-- 7.4 Bottom 10 hospitals by admission volume
-- Insight: Identifies hospitals with the lowest recorded admission counts.

SELECT
    hospital,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_los

FROM patient_admissions

GROUP BY hospital

ORDER BY total_admissions ASC, hospital

LIMIT 10;


-- 7.5 Admission type mix by hospital
-- Insight: Shows the percentage distribution of admission types
-- within each hospital.

WITH hospital_admissions AS (

    SELECT
        hospital,
        admission_type,
        COUNT(*) AS admission_count

    FROM patient_admissions

    GROUP BY hospital, admission_type

)

SELECT
    hospital,

    admission_type,

    admission_count,

    ROUND(
        admission_count * 100.0 /
        SUM(admission_count) OVER (
            PARTITION BY hospital
        ),
        2
    ) AS admission_percentage

FROM hospital_admissions

ORDER BY hospital, admission_count DESC;


-- 7.6 Most frequently used room numbers
-- Insight: Identifies room numbers appearing most often in admission records.
-- This is usage frequency, not actual occupancy.

SELECT
    room_number,

    COUNT(*) AS admission_count

FROM patient_admissions

WHERE room_number IS NOT NULL

GROUP BY room_number

ORDER BY admission_count DESC

LIMIT 20;


-- ============================================================
-- 8. MEDICATION AND TEST RESULTS
-- ============================================================

-- 8.1 Medication usage by medical condition
-- Insight: Shows which medications are most frequently recorded
-- for each medical condition.

SELECT
    medical_condition,

    medication,

    COUNT(*) AS medication_count,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY medical_condition
        ),
        2
    ) AS percentage_within_condition

FROM patient_admissions

GROUP BY medical_condition, medication

ORDER BY medical_condition, medication_count DESC;


-- 8.2 Test-result distribution by medical condition
-- Insight: Compares Normal, Abnormal and Inconclusive results
-- across medical conditions.

SELECT
    medical_condition,

    test_results,

    COUNT(*) AS total_records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY medical_condition
        ),
        2
    ) AS result_percentage

FROM patient_admissions

GROUP BY medical_condition, test_results

ORDER BY medical_condition, total_records DESC;


-- 8.3 Test-result distribution by age group
-- Insight: Identifies how test-result categories vary across age groups.

WITH age_test_results AS (

    SELECT

        CASE
            WHEN age BETWEEN 0 AND 17 THEN '0-17'
            WHEN age BETWEEN 18 AND 35 THEN '18-35'
            WHEN age BETWEEN 36 AND 50 THEN '36-50'
            WHEN age BETWEEN 51 AND 64 THEN '51-64'
            WHEN age BETWEEN 65 AND 120 THEN '65+'
            ELSE 'Unknown'
        END AS age_group,

        test_results,

        COUNT(*) AS total_records

    FROM patient_admissions

    GROUP BY age_group, test_results

)

SELECT
    age_group,

    test_results,

    total_records,

    ROUND(
        total_records * 100.0 /
        SUM(total_records) OVER (
            PARTITION BY age_group
        ),
        2
    ) AS result_percentage

FROM age_test_results

ORDER BY age_group, total_records DESC;


-- 8.4 Test-result distribution by medication
-- Insight: Compares test-result categories across medication groups.
-- This is descriptive analysis, not evidence of medication effectiveness.

SELECT
    medication,

    test_results,

    COUNT(*) AS total_records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY medication
        ),
        2
    ) AS result_percentage

FROM patient_admissions

GROUP BY medication, test_results

ORDER BY medication, total_records DESC;


-- 8.5 Average billing and LOS by test result
-- Insight: Compares positive billing and average stay duration
-- across test-result categories.

SELECT
    test_results,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_los

FROM patient_admissions

GROUP BY test_results

ORDER BY total_admissions DESC;


-- ============================================================
-- 9. CROSS-DIMENSIONAL INSIGHTS
-- ============================================================

-- 9.1 Insurance provider vs admission type vs average billing
-- Insight: Compares billing patterns across insurers and admission types.
-- Total revenue alias is retained for existing Power BI compatibility;
-- it represents positive billed amounts, not confirmed collections.

SELECT
    insurance_provider,

    admission_type,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue

FROM patient_admissions

GROUP BY insurance_provider, admission_type

ORDER BY insurance_provider, total_revenue DESC;


-- 9.2 Condition vs gender vs average LOS
-- Insight: Compares average length of stay by medical condition and gender.

SELECT
    medical_condition,

    gender,

    COUNT(*) AS total_admissions,

    ROUND(
        AVG(DATEDIFF(discharge_date, date_of_admission)),
        2
    ) AS average_los

FROM patient_admissions

WHERE discharge_date >= date_of_admission

GROUP BY medical_condition, gender

ORDER BY medical_condition, average_los DESC;


-- 9.3 High-cost and long-stay outliers
-- Insight: Identifies admissions above the 90th percentile
-- for positive billing or valid length of stay.
-- Uses the nearest-rank percentile approach.

WITH billing_ranked AS (

    SELECT
        billing_amount,

        ROW_NUMBER() OVER (
            ORDER BY billing_amount
        ) AS row_num,

        COUNT(*) OVER () AS total_rows

    FROM patient_admissions

    WHERE billing_amount > 0

),

billing_threshold AS (

    SELECT
        MAX(
            CASE
                WHEN row_num = CEIL(total_rows * 0.90)
                THEN billing_amount
            END
        ) AS billing_p90

    FROM billing_ranked

),

los_ranked AS (

    SELECT
        los_days,

        ROW_NUMBER() OVER (
            ORDER BY los_days
        ) AS row_num,

        COUNT(*) OVER () AS total_rows

    FROM (

        SELECT
            DATEDIFF(discharge_date, date_of_admission) AS los_days

        FROM patient_admissions

        WHERE discharge_date >= date_of_admission

    ) AS valid_los

),

los_threshold AS (

    SELECT
        MAX(
            CASE
                WHEN row_num = CEIL(total_rows * 0.90)
                THEN los_days
            END
        ) AS los_p90

    FROM los_ranked

)

SELECT
    p.patient_id,

    p.medical_condition,

    p.hospital,

    p.billing_amount,

    DATEDIFF(
        p.discharge_date,
        p.date_of_admission
    ) AS length_of_stay_days,

    bt.billing_p90,

    lt.los_p90

FROM patient_admissions AS p

CROSS JOIN billing_threshold AS bt

CROSS JOIN los_threshold AS lt

WHERE p.billing_amount > 0

  AND p.discharge_date >= p.date_of_admission

  AND (
      p.billing_amount > bt.billing_p90

      OR

      DATEDIFF(
          p.discharge_date,
          p.date_of_admission
      ) > lt.los_p90
  )

ORDER BY p.billing_amount DESC;


-- ============================================================
-- 10. REUSABLE SUMMARY VIEWS FOR POWER BI
-- ============================================================

-- 10.1 Medical condition summary view
-- Insight: Provides condition-level admission, LOS and billing metrics.

CREATE OR REPLACE VIEW vw_condition_summary AS

SELECT
    medical_condition,

    COUNT(*) AS total_admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM patient_admissions),
        2
    ) AS admission_percentage,

    ROUND(
        AVG(
            CASE
                WHEN discharge_date >= date_of_admission
                THEN DATEDIFF(discharge_date, date_of_admission)
            END
        ),
        2
    ) AS average_los,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue

FROM patient_admissions

GROUP BY medical_condition;


-- 10.2 Monthly admission trend view
-- Insight: Provides monthly admission and billing metrics for Power BI.

CREATE OR REPLACE VIEW vw_monthly_trends AS

SELECT
    YEAR(date_of_admission) AS admission_year,

    MONTH(date_of_admission) AS admission_month,

    DATE_FORMAT(date_of_admission, '%Y-%m-01') AS month_start,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing

FROM patient_admissions

WHERE date_of_admission IS NOT NULL

GROUP BY
    YEAR(date_of_admission),
    MONTH(date_of_admission);


-- 10.3 Insurance provider billing view
-- Insight: Summarizes admissions and positive billed amounts by provider.

CREATE OR REPLACE VIEW vw_provider_revenue AS

SELECT
    insurance_provider,

    COUNT(*) AS total_admissions,

    ROUND(
        SUM(CASE WHEN billing_amount > 0
                 THEN billing_amount ELSE 0 END),
        2
    ) AS total_revenue,

    ROUND(
        AVG(CASE WHEN billing_amount > 0
                 THEN billing_amount END),
        2
    ) AS average_billing

FROM patient_admissions

GROUP BY insurance_provider;


-- 10.4 Verify the created views

SELECT
    medical_condition,
    total_admissions,
    admission_percentage,
    average_los,
    average_billing,
    total_revenue
FROM vw_condition_summary
ORDER BY total_admissions DESC;


SELECT
    admission_year,
    admission_month,
    month_start,
    total_admissions,
    total_revenue
FROM vw_monthly_trends
ORDER BY month_start;


SELECT
    insurance_provider,
    total_admissions,
    total_revenue,
    average_billing
FROM vw_provider_revenue
ORDER BY total_revenue DESC;


-- ============================================================
-- 11. SUGGESTED INDEXES
-- ============================================================

-- Insight: Indexes can improve filtering and lookup performance.
-- Check existing indexes before creating these.
-- Run each CREATE INDEX statement only if its index does not exist.
-- MySQL 8.0 does not support CREATE INDEX IF NOT EXISTS.

SHOW INDEX FROM patient_admissions;


-- Execute these statements only when the corresponding indexes
-- are not already present.

CREATE INDEX idx_admission_date
ON patient_admissions(date_of_admission);


CREATE INDEX idx_medical_condition
ON patient_admissions(medical_condition);


CREATE INDEX idx_insurance_provider
ON patient_admissions(insurance_provider);


CREATE INDEX idx_hospital
ON patient_admissions(hospital);


-- ============================================================
-- 12. EXECUTIVE SUMMARY: TOP 5 BUSINESS QUESTIONS
-- ============================================================

-- 1. Admission demand:
--    Which medical conditions and age groups account for the most
--    hospital admissions?
--
-- 2. Financial performance:
--    Which hospitals, insurance providers and admission types have
--    the highest positive billed amounts?
--
-- 3. Patient flow:
--    What is the average length of stay, and which conditions or hospitals
--    have longer patient stays?
--
-- 4. Operational analysis:
--    How do admission volumes, admission types and length of stay
--    vary across doctors and hospitals?
--
-- 5. Clinical and cost monitoring:
--    How do test results and medication records vary by condition,
--    and which admissions have unusually high billing or long stays?
--
-- IMPORTANT:
-- These are business questions to investigate.
-- Actual executive findings must be based on the query results.
--
-- Data interpretation limitations:
-- - Patient_ID is a row-level identifier, not a verified stable patient identity.
-- - Billing amounts do not establish actual collected payments.
-- - Admission counts do not establish provider quality or efficiency.
-- - Room frequency does not establish room occupancy.
-- - Medication and test-result patterns do not establish treatment effectiveness.


-- ============================================================
-- 13. FINAL VERIFICATION
-- ============================================================

-- Verify total records

SELECT
    COUNT(*) AS total_records
FROM patient_admissions;


-- Verify created views

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


-- Verify indexes

SHOW INDEX FROM patient_admissions;


-- Final verification of the three Power BI views

SELECT *
FROM vw_condition_summary
LIMIT 10;


SELECT *
FROM vw_monthly_trends
ORDER BY month_start
LIMIT 10;


SELECT *
FROM vw_provider_revenue
LIMIT 10;


-- ============================================================
-- END OF HEALTHCARE OPERATIONS ANALYTICS SQL ANALYSIS
-- ============================================================
