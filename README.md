# Healthcare Operations Analytics

### End-to-End Data Analytics Project | Python | MySQL | Power BI | Machine Learning

An end-to-end healthcare analytics project exploring hospital admission records through data preparation, exploratory data analysis, statistical hypothesis testing, SQL analysis, machine learning experiments, and interactive Power BI dashboards.

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Project Objectives](#2-project-objectives)
3. [Tools and Technologies](#3-tools-and-technologies)
4. [Dataset Overview](#4-dataset-overview)
5. [Project Workflow](#5-project-workflow)
6. [Python Data Analysis](#6-python-data-analysis)
7. [Admission Forecasting Using Machine Learning](#7-admission-forecasting-using-machine-learning)
8. [MySQL Database Development and SQL Analysis](#8-mysql-database-development-and-sql-analysis)
9. [Power BI Dashboard](#9-power-bi-dashboard)
10. [DAX Measures](#10-dax-measures)
11. [Business Questions Addressed](#11-business-questions-addressed)
12. [Project Limitations](#12-project-limitations)
13. [Project Folder Structure](#13-project-folder-structure)
14. [Project Execution Guide](#14-project-execution-guide)
15. [Project Documentation](#15-project-documentation)
16. [Future Improvements](#16-future-improvements)
17. [Conclusion](#17-conclusion)

---

## 1. Project Overview

Healthcare Operations Analytics is an end-to-end data analytics project focused on understanding hospital admission records and identifying patterns in patient demographics, medical conditions, billing amounts, length of stay, and hospital operations.

The project uses multiple technologies to demonstrate a complete analytics workflow:

- **Python:** Data cleaning, feature engineering, exploratory data analysis, statistical testing, and machine learning experiments.
- **MySQL:** Database development and SQL-based business analysis.
- **Power BI:** Interactive dashboards and operational reporting.
- **Machine Learning:** Experimental forecasting of daily hospital admission counts.

The primary objective is to transform healthcare admission records into meaningful analytical insights and present the findings through structured analysis and interactive visualizations.

## 2. Project Objectives

The main objectives of this project are to:

1. Understand the structure and quality of healthcare admission data.
2. Clean and prepare the dataset using Python.
3. Identify patterns in patient demographics and medical conditions.
4. Analyze billing amounts and insurance provider patterns.
5. Examine length of stay and admission trends.
6. Investigate selected relationships using statistical hypothesis testing.
7. Explore daily hospital admission forecasting using machine learning.
8. Develop a MySQL database and perform SQL-based analysis.
9. Build interactive Power BI dashboards.
10. Document analytical findings, limitations, and potential improvements.

## 3. Tools and Technologies

| Technology       | Purpose                               |
| ---------------- | ------------------------------------- |
| Python           | Data preparation and analysis         |
| Pandas           | Data manipulation and cleaning        |
| NumPy            | Numerical calculations                |
| Matplotlib       | Data visualization                    |
| Seaborn          | Statistical visualization             |
| SciPy            | Statistical hypothesis testing        |
| Scikit-learn     | Machine learning and model evaluation |
| Joblib           | Model serialization                   |
| Jupyter Notebook | Interactive analysis environment      |
| MySQL 8.0        | Database management and SQL analysis  |
| Power BI Desktop | Interactive dashboard development     |
| DAX              | Measures and analytical calculations  |
| VS Code          | Development environment               |
| Git              | Version control                       |
| GitHub           | Source code hosting and portfolio     |

## 4. Dataset Overview

The project uses a hospital patient admission dataset containing demographic, clinical, admission, billing, and hospital-related information.

### Dataset Information

| Item                     | Description             |
| ------------------------ | ----------------------- |
| Original Records         | 55,500                  |
| Processed Records        | 55,392                  |
| Dataset Period           | 8 May 2019 – 7 May 2024 |
| Original Source Fields   | 16                      |
| Processed Dataset Fields | 25                      |
| Domain                   | Healthcare Analytics    |

The original `Name` field was removed during data preparation and replaced with a generated `Patient_ID`.

**Important:** `Patient_ID` is a row-level identifier generated for analytical purposes. It does not establish the identity of an individual patient or link multiple admissions belonging to the same person.

The original and processed datasets are maintained locally and are not included in this public repository.

### Main Dataset Attributes

| Column              | Description                                  |
| ------------------- | -------------------------------------------- |
| Patient_ID          | Generated row-level identifier               |
| Age                 | Age recorded for the admission               |
| Gender              | Gender recorded in the dataset               |
| Blood Type          | Recorded blood group                         |
| Medical Condition   | Medical condition associated with the record |
| Date of Admission   | Admission date                               |
| Doctor              | Doctor associated with the record            |
| Hospital            | Hospital associated with the record          |
| Insurance Provider  | Recorded insurance provider                  |
| Billing Amount      | Recorded billing amount                      |
| Room Number         | Room number recorded                         |
| Admission Type      | Admission category                           |
| Discharge Date      | Discharge date                               |
| Medication          | Medication recorded                          |
| Test Results        | Test result category                         |
| Length_of_Stay_Days | Original length-of-stay value                |

Additional analytical features were created during data preparation.

For detailed column descriptions, data types, and data quality information, refer to [`docs/data_dictionary.md`](docs/data_dictionary.md).

## 5. Project Workflow

The project follows an end-to-end data analytics workflow:

1. Dataset inspection and understanding.
2. Data quality assessment.
3. Data cleaning and preparation.
4. Feature engineering.
5. Exploratory Data Analysis (EDA).
6. Statistical hypothesis testing.
7. Admission forecasting experiments.
8. MySQL database development.
9. SQL-based business analysis.
10. Power BI data preparation.
11. DAX measure development.
12. Interactive dashboard creation.
13. Business insights and project documentation.

## 6. Python Data Analysis

### 6.1 Data Cleaning and Preparation

**Main files:**

- `src/prepare_data.py`
- `notebooks/01_healthcare_eda.ipynb`

Python and Pandas were used to inspect, clean, and prepare the healthcare admission dataset.

The data preparation process included:

- Checking dataset dimensions and data types.
- Identifying missing values.
- Examining duplicate records.
- Validating date columns.
- Investigating negative and unusual billing values.
- Checking length-of-stay consistency.
- Standardizing categorical values.
- Removing the original `Name` field.
- Generating a row-level `Patient_ID`.
- Creating additional analytical features.

The resulting local processed dataset contains **55,392 records**.

### 6.2 Feature Engineering

Additional features were created to support the analysis.

| Feature                | Description                                                          |
| ---------------------- | -------------------------------------------------------------------- |
| `Calculated_Stay_Days` | Calculates the difference between discharge and admission dates      |
| `Stay_Mismatch`        | Identifies differences between recorded and calculated stay duration |
| `Age_Group`            | Groups records by age range                                          |
| `Billing_Per_Day`      | Calculates billing amount per calculated stay day                    |
| `Admission_Month`      | Extracts the admission month number                                  |
| `Admission_Month_Name` | Extracts the admission month name                                    |
| `Admission_Season`     | Categorizes admission season                                         |
| `Admission_Weekday`    | Identifies the weekday of admission                                  |
| `Long_Stay`            | Classifies longer and normal stays                                   |

**Data handling note:** Zero-day stays require special handling when calculating billing per day to avoid division-by-zero errors.

### 6.3 Exploratory Data Analysis (EDA)

**Notebook:** `notebooks/01_healthcare_eda.ipynb`

EDA was performed to understand distributions, compare categories, investigate relationships, and identify patterns in the available dataset.

**Univariate Analysis**

- Age distribution.
- Gender distribution.
- Blood group distribution.
- Medical condition distribution.
- Admission type distribution.
- Insurance provider distribution.
- Medication and test result distributions.
- Billing amount distribution.
- Length-of-stay distribution.

**Bivariate Analysis**

- Age group vs. medical condition.
- Gender vs. medical condition.
- Admission type vs. length of stay.
- Medical condition vs. billing amount.
- Insurance provider vs. billing amount.
- Hospital vs. admission records.
- Medical condition vs. length of stay.

**Time-Based Analysis**

- Monthly admission patterns.
- Yearly admission trends.
- Weekday admission patterns.
- Seasonal admission patterns.
- Admission trends across medical conditions.

Monthly comparisons consider both year and month because the dataset covers multiple years.

**Financial Analysis**

- Billing amount distribution.
- Average billing amount.
- Billing by insurance provider.
- Billing by medical condition.
- Billing per day.
- Investigation of unusual billing values.

**Length-of-Stay Analysis**

- Average length of stay.
- Minimum and maximum stay duration.
- Length of stay by medical condition.
- Length of stay by admission type.
- Long-stay records.
- Recorded versus calculated stay duration.

### 6.4 Statistical Hypothesis Testing

Statistical tests were performed to investigate selected relationships and differences in the dataset.

| Statistical Test    | Variables Examined                       | Purpose                                                                          |
| ------------------- | ---------------------------------------- | -------------------------------------------------------------------------------- |
| Kruskal–Wallis Test | Billing Amount across Medical Conditions | Examines differences in billing distributions across multiple independent groups |
| Chi-Square Test     | Medical Condition vs. Test Results       | Examines association between categorical variables                               |
| Chi-Square Test     | Gender vs. Admission Type                | Examines association between categorical variables                               |
| Mann–Whitney U Test | Billing Amount by Gender                 | Compares billing distributions between two independent groups                    |

Additional statistical methods include:

- Epsilon-squared effect size.
- Cramér's V effect size.
- Rank-biserial correlation.
- Expected-frequency validation for Chi-Square tests.
- Holm multiple-testing correction.
- Adjusted pairwise comparisons following a significant Kruskal–Wallis result.

**Interpretation:** Statistical significance does not establish causation. Results should be interpreted alongside effect sizes, test assumptions, and dataset limitations.

## 7. Admission Forecasting Using Machine Learning

**Notebook:** `notebooks/02_healthcare_admission_forecasting.ipynb`

A separate machine learning experiment was developed to explore daily hospital admission counts by medical condition.

### 7.1 Forecasting Objective

The objective was to investigate whether historical daily admission patterns could be used to estimate admission counts.

This is an **admission-count forecasting experiment**. It does not predict individual patient readmissions or disease incidence.

### 7.2 Models Evaluated

The following regression algorithms were explored:

1. Ridge Regression.
2. Random Forest Regressor.
3. HistGradientBoosting Regressor.

### 7.3 Evaluation Metrics

| Metric   | Purpose                                                      |
| -------- | ------------------------------------------------------------ |
| MAE      | Measures average absolute prediction error                   |
| RMSE     | Measures the square root of average squared prediction error |
| R² Score | Measures the proportion of variance explained by the model   |

### 7.4 Model Evaluation Results

Ridge Regression achieved the lowest MAE and RMSE among the tested models.

However, **all evaluated models produced negative R² scores**.

This indicates that the tested models did not demonstrate reliable predictive performance relative to a mean-based prediction baseline on the evaluation data.

The forecasting results are experimental and should not be considered production-ready.

**Model artifact:** `models/admission_forecasting_model.joblib`

## 8. MySQL Database Development and SQL Analysis

**Database:** `healthcare_analytics`
**Main table:** `patient_admissions`

**SQL files:**

- `sql/01_create_schema.sql`
- `sql/02_healthcare_sql_insights.sql`

MySQL 8.0 was used to create the healthcare database and perform structured SQL analysis.

The verified database workflow contains **55,392 admission records**.

### 8.1 SQL Analysis Areas

The SQL analysis covers:

1. Data quality checks.
2. Patient demographics.
3. Medical condition analysis.
4. Financial analysis.
5. Length-of-stay analysis.
6. Admission trends.
7. Operational performance.
8. Medication and test results.
9. Cross-dimensional insights.
10. Reusable summary views for Power BI.
11. Suggested indexes.
12. Executive summary business questions.
13. Final verification.

### 8.2 Example SQL Queries

**Total Admission Records**

```sql
SELECT
    COUNT(*) AS total_admissions
FROM patient_admissions;
```

**Admission Records by Medical Condition**

```sql
SELECT
    medical_condition,
    COUNT(*) AS total_admissions
FROM patient_admissions
GROUP BY medical_condition
ORDER BY total_admissions DESC;
```

**Average Billing by Insurance Provider**

```sql
SELECT
    insurance_provider,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM patient_admissions
WHERE billing_amount > 0
GROUP BY insurance_provider
ORDER BY average_billing DESC;
```

**Average Length of Stay by Admission Type**

```sql
SELECT
    admission_type,
    ROUND(
        AVG(
            DATEDIFF(
                discharge_date,
                date_of_admission
            )
        ),
        2
    ) AS average_stay_days
FROM patient_admissions
GROUP BY admission_type;
```

These examples use snake_case column names. Confirm that the names match the final MySQL schema before executing them.

### 8.3 Reusable SQL Views

The project creates three summary views:

- `vw_condition_summary`
- `vw_monthly_trends`
- `vw_provider_revenue`

These views support reusable analysis and Power BI reporting.

The SQL analysis also includes suggested indexes to support database query performance. Their actual benefit depends on query patterns, table size, and the database execution plan.

## 9. Power BI Dashboard

**Report:** `powerbi/Healthcare_Analytics.pbix`

Power BI Desktop was used to develop an interactive **five-page dashboard** for presenting healthcare admission patterns and operational metrics.

### Dashboard Pages

#### Page 1: Overview

**Objective:** Provide a high-level summary of the available admission records.

Key analysis areas:

- Total admission records.
- Demographic overview.
- Medical condition distribution.
- Admission type distribution.
- Billing summary.

#### Page 2: Patient Demographics

**Objective:** Understand the demographic characteristics of admission records.

Key analysis areas:

- Age distribution.
- Gender distribution.
- Blood group distribution.
- Age group comparisons.

#### Page 3: Clinical Analysis

**Objective:** Explore clinical categories and recorded test results.

Key analysis areas:

- Medical condition distribution.
- Medication distribution.
- Test result analysis.
- Clinical admission patterns.

#### Page 4: Financial Analysis

**Objective:** Examine recorded billing amounts across different categories.

Key analysis areas:

- Total positive billing.
- Average positive billing.
- Billing by insurance provider.
- Billing by medical condition.
- Average billing by admission type.

#### Page 5: Hospital Operations Analysis

**Objective:** Examine admission activity across hospitals and doctors.

Key analysis areas:

- Number of hospitals.
- Number of doctors.
- Admission records by hospital.
- Doctors associated with more admission records.
- Average length of stay by hospital.
- Admission type distribution by hospital.
- Monthly admission trends.

### Dashboard Screenshots

Dashboard screenshots are maintained in:

`reports/screenshots/`

Add the actual screenshot filenames and image previews here after verifying the files in the project folder.

## 10. DAX Measures

DAX measures were used to calculate key operational metrics in Power BI.

**Total Admissions**

```dax
Total Admissions =
COUNTROWS(patient_admissions)
```

**Total Hospitals**

```dax
Total Hospitals =
DISTINCTCOUNT(patient_admissions[Hospital])
```

**Total Doctors**

```dax
Total Doctors =
DISTINCTCOUNT(patient_admissions[Doctor])
```

**Total Positive Billing**

```dax
Total Positive Billing =
CALCULATE(
    SUM(patient_admissions[billing_amount]),
    patient_admissions[billing_amount] > 0
)
```

**Average Positive Billing**

```dax
Average Positive Billing =
CALCULATE(
    AVERAGE(patient_admissions[billing_amount]),
    patient_admissions[billing_amount] > 0
)
```

**Average Length of Stay**

```dax
Average Length of Stay =
AVERAGEX(
    patient_admissions,
    DATEDIFF(
        patient_admissions[date_of_admission],
        patient_admissions[discharge_date],
        DAY
    )
)
```

These are representative DAX definitions. Confirm that table names, column names, and measure logic match the final Power BI data model.

## 11. Business Questions Addressed

The project explores operational questions across four main areas.

### Patient Demographics

- Which age groups account for more admission records?
- How are admission records distributed by gender?
- What is the distribution of blood groups?

### Clinical Analysis

- Which medical conditions appear most frequently?
- How are test results distributed?
- What medication categories appear in the records?

### Financial Analysis

- How does billing vary across medical conditions?
- How do average billed amounts differ across insurance providers?
- How does billing vary across admission types?

### Hospital Operations

- Which hospitals have the highest number of admission records?
- Which doctors are associated with more admission records?
- How does length of stay vary across hospitals?
- How do admission types vary across hospitals?
- How do admission records change over time?

Numerical findings and recommendations should be reported only after validating the corresponding Python, SQL, or Power BI results.

## 12. Project Limitations

The following limitations should be considered when interpreting the analysis.

**Patient Identification**

The original `Name` column was removed, and a generated `Patient_ID` was added as a row-level identifier. This identifier does not establish individual patient identity or link multiple admissions belonging to the same person. Therefore, reliable patient-level readmission analysis is not supported.

**Billing Amount**

`Billing Amount` represents a recorded billed amount. It does not necessarily represent payments received or actual hospital revenue.

**Negative Billing Values**

Negative billing amounts may represent adjustments or other accounting situations. They require investigation rather than automatic classification as invalid.

**Room Number**

Room number frequency alone cannot establish room occupancy or room utilization.

**Forecasting Performance**

All tested forecasting models produced negative R² scores. The current models should not be considered reliable operational forecasting tools.

**Seasonal Analysis**

Seasonal categories use a Northern Hemisphere mapping. They should not be interpreted as evidence of climate-related healthcare effects.

**Statistical Interpretation**

Statistical significance does not establish causation. Statistical tests also rely on assumptions, including independent observations. The available row-level identifier cannot verify independence at the individual-patient level.

**Dataset Privacy**

Removing direct identifiers does not automatically guarantee anonymisation. The original and processed datasets are excluded from the public repository pending appropriate privacy and redistribution checks.

## 13. Project Folder Structure

```text
Healthcare_Analytics/
│
├── data/
│   ├── raw/                         # Local source data (not published)
│   └── processed/                   # Local processed data (not published)
│
├── docs/
│   ├── data_dictionary.md
│   └── PROJECT_DOCUMENTATION.md
│
├── models/
│   └── admission_forecasting_model.joblib
│
├── notebooks/
│   ├── 01_healthcare_eda.ipynb
│   └── 02_healthcare_admission_forecasting.ipynb
│
├── powerbi/
│   └── Healthcare_Analytics.pbix
│
├── reports/
│   ├── insights/
│   └── screenshots/
│
├── sql/
│   ├── 01_create_schema.sql
│   ├── 02_healthcare_sql_insights.sql
│   └── sql_analysis.py
│
├── src/
│   └── prepare_data.py
│
├── .gitignore
├── README.md
└── requirements.txt
```

**Repository notes:**

- Original and processed datasets are maintained locally and excluded from GitHub.
- The SQL backup file is maintained locally and excluded from the public repository.
- Empty `.gitkeep` files may be used to preserve required folder structures.
- The folder structure above should be updated if the actual repository contents differ.

## 14. Project Execution Guide

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

```bash
cd Healthcare_Analytics
```

### Step 2: Create a Virtual Environment

```bash
python -m venv .venv
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Prepare the Dataset

Place an appropriately licensed source dataset in the local `data/raw/` directory.

Run:

```bash
python src/prepare_data.py
```

The script should generate the processed dataset at:

```text
data/processed/healthcare_anonymized.csv
```

The dataset is not included in the public repository. Users must obtain an appropriately licensed dataset separately.

### Step 5: Run the EDA Notebook

Open:

```text
notebooks/01_healthcare_eda.ipynb
```

Execute the cells in order.

### Step 6: Run the Forecasting Notebook

Open:

```text
notebooks/02_healthcare_admission_forecasting.ipynb
```

Execute the cells and review the model evaluation results.

### Step 7: Set Up MySQL

Execute the schema creation script:

```text
sql/01_create_schema.sql
```

Load the permitted dataset into the database using the documented schema and import process.

Then execute:

```text
sql/02_healthcare_sql_insights.sql
```

Verify the database, table, record count, views, and query results.

### Step 8: Open the Power BI Report

Open:

```text
powerbi/Healthcare_Analytics.pbix
```

Configure the appropriate data connection and refresh the report when the required local dataset and database are available.

## 15. Project Documentation

Additional documentation is available in the `docs/` directory.

| Document                   | Description                                                              |
| -------------------------- | ------------------------------------------------------------------------ |
| `PROJECT_DOCUMENTATION.md` | Detailed project methodology, implementation, analysis, and explanations |
| `data_dictionary.md`       | Dataset columns, descriptions, data types, and data quality information  |

## 16. Future Improvements

Potential future improvements include:

- Improve forecasting performance using stronger time-series features and suitable validation strategies.
- Explore additional forecasting algorithms.
- Introduce a calendar dimension in Power BI.
- Add more detailed hospital performance comparisons.
- Improve dashboard navigation and drill-through analysis.
- Add validated business findings and recommendations.
- Explore additional appropriately licensed healthcare datasets.
- Investigate privacy-preserving approaches for publishing sample data.

## 17. Conclusion

Healthcare Operations Analytics demonstrates an end-to-end data analytics workflow using Python, MySQL, machine learning, and Power BI.

The project covers data preparation, exploratory analysis, statistical hypothesis testing, admission forecasting experiments, database development, SQL business analysis, and interactive dashboard creation.

It also highlights the importance of data quality, appropriate statistical methods, accurate metric definitions, responsible handling of healthcare-related information, and honest interpretation of machine learning performance.

Through this project, practical experience was gained in data analytics, SQL, statistical analysis, machine learning evaluation, and business intelligence.

---

**Project:** Healthcare Operations Analytics
**Domain:** Healthcare Analytics

## 18. Author

**Raju Punyamurthi**

Aspiring Data Analyst interested in data analytics, business intelligence, and machine learning.

**Technical Skills:**
- Python
- SQL (MySQL)
- Excel
- Power BI
- Exploratory Data Analysis
- Statistics
- Machine Learning

**Connect with me:**
- **GitHub:** [Your GitHub Profile](## 18. Author

**Raju Punyamurthi**

Aspiring Data Analyst interested in data analytics, business intelligence, and machine learning.

**Technical Skills:**
- Python
- SQL (MySQL)
- Excel
- Power BI
- Exploratory Data Analysis
- Statistics
- Machine Learning

**Connect with me:**
- **GitHub:** [ GitHub Profile](https://github.com/rajupunyamurthi019-beep)
- **LinkedIn:** [LinkedIn Profile](https://www.linkedin.com/in/punyamurthi-raju-62605a399?utm_source=share_via&utm_content=profile&utm_medium=member_android)

---

If you find this project useful, feel free to explore the repository and share your feedback.