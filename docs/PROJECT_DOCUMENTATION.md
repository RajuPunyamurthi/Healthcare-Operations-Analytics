# Healthcare_Analytics

## Complete Project Documentation

## 1. Project Overview

Healthcare Operations Analytics is an end-to-end data analytics project designed to explore hospital admission patterns, patient demographics, medical conditions, billing information, and hospital operations.

The project combines Python, Exploratory Data Analysis (EDA), statistical analysis, MySQL, machine learning, and Microsoft Power BI to transform healthcare data into meaningful analytical insights.

The primary objective is to understand historical hospital admission patterns and provide useful information that can support healthcare operational analysis and decision-making.

### Project Objectives

- Understand patient admission patterns over time.
- Analyze patient demographics and medical conditions.
- Examine billing amounts and length of hospital stays.
- Identify relationships and patterns within healthcare data.
- Perform statistical analysis and hypothesis testing.
- Use MySQL to answer healthcare business questions.
- Explore daily admission forecasting using machine learning.
- Develop an interactive Power BI dashboard for reporting and visualization.

## 2. Technology Stack

| Technology       | Purpose                                  |
| ---------------- | ---------------------------------------- |
| Python           | Data preparation and analysis            |
| Pandas           | Data manipulation and cleaning           |
| NumPy            | Numerical operations                     |
| Matplotlib       | Data visualization                       |
| Seaborn          | Statistical visualization                |
| SciPy            | Statistical testing                      |
| Scikit-learn     | Machine learning and model evaluation    |
| MySQL 8.0        | Database management and SQL analysis     |
| Power BI         | Interactive dashboards and reporting     |
| Jupyter Notebook | Exploratory analysis and experimentation |
| VS Code          | Development environment                  |
| Git and GitHub   | Version control and project hosting      |
| Joblib           | Saving the trained forecasting model     |

## 3. Dataset Description

The project uses a healthcare hospital admissions dataset.

### Dataset Overview

| Attribute            | Description             |
| -------------------- | ----------------------- |
| Original records     | 55,500                  |
| Processed records    | 55,392                  |
| Original columns     | 16                      |
| Processed columns    | 25                      |
| Date range           | 8 May 2019 – 7 May 2024 |
| Analysis level       | Admission records       |
| Generated identifier | Patient_ID              |

The processed dataset contains additional engineered columns used for analysis.

### Data Preparation

The preparation process includes:

1. Loading the original dataset.
2. Inspecting column names and data types.
3. Checking missing values.
4. Identifying duplicate records.
5. Checking invalid and inconsistent values.
6. Removing the original `Name` field from the analysis dataset.
7. Generating a row-level pseudonymous `Patient_ID`.
8. Preparing derived features for analytical use.
9. Exporting the prepared dataset for subsequent analysis.

### Important Dataset Limitation

The generated `Patient_ID` is a row-level identifier. It does not establish the identity of an individual patient or connect multiple admissions belonging to the same person.

Therefore, the dataset cannot reliably support patient-level readmission analysis.

The processed dataset is excluded from the public GitHub repository pending privacy, licensing, and redistribution review.

## 4. Exploratory Data Analysis (EDA)

EDA was performed using Python to understand the structure, distribution, and relationships within the healthcare dataset.

### 4.1 Data Understanding

Initial analysis included:

- Dataset dimensions.
- Column names and data types.
- Statistical summaries.
- Missing-value inspection.
- Duplicate-record inspection.
- Unique-value analysis.
- Invalid-value checks.

### 4.2 Patient Demographics Analysis

This analysis explores:

- Age distribution.
- Gender distribution.
- Patient distribution across demographic groups.
- Admission patterns across different age groups.

**Business purpose:** Understand the demographic composition of hospital admissions.

### 4.3 Medical Condition Analysis

The analysis examines:

- Distribution of medical conditions.
- Admission patterns by condition.
- Relationships between medical conditions and other available variables.
- Medical condition trends over the available period.

**Business purpose:** Understand which medical conditions are represented most frequently in the admission records.

### 4.4 Admission Analysis

The analysis explores:

- Admission types.
- Admission trends over time.
- Monthly and yearly admission patterns.
- Distribution of admission records across categories.

**Business purpose:** Understand historical hospital admission activity.

### 4.5 Billing Analysis

The analysis examines:

- Billing amount distribution.
- Average billing amount.
- Billing differences across medical conditions.
- Billing patterns across admission categories.
- Monthly billing trends.

**Business purpose:** Understand recorded billing patterns and differences across categories.

**Interpretation limitation:** Billing Amount represents the recorded billing field. It should not automatically be interpreted as actual revenue, collected payments, or profit.

### 4.6 Length of Stay Analysis

The analysis examines:

- Distribution of hospital stay duration.
- Average length of stay.
- Length of stay across medical conditions.
- Relationships between stay duration and billing amounts.

**Business purpose:** Explore hospital stay patterns and their relationship with other available variables.

## 5. Statistical Analysis and Hypothesis Testing

Statistical analysis was conducted to investigate relationships and differences between selected healthcare variables.

The project uses statistical tests rather than relying only on visual observations.

### Statistical Methods

| Statistical method     | Purpose                                            |
| ---------------------- | -------------------------------------------------- |
| Descriptive Statistics | Summarize numerical variables                      |
| Mann–Whitney U Test    | Compare two independent groups                     |
| Kruskal–Wallis Test    | Compare multiple independent groups                |
| Chi-square Test        | Examine associations between categorical variables |
| Effect Size            | Measure the magnitude of observed differences      |
| Holm Correction        | Adjust for multiple statistical comparisons        |

### Hypothesis Testing Process

The general testing process includes:

1. Define the null hypothesis (H₀).
2. Define the alternative hypothesis (H₁).
3. Select an appropriate statistical test.
4. Calculate the test statistic and p-value.
5. Apply multiple-comparison correction where appropriate.
6. Examine effect sizes.
7. Interpret the findings in the context of the dataset.

### Interpretation

A statistically significant result does not automatically indicate a large or practically important difference.

The p-value, effect size, sample characteristics, and limitations should all be considered when interpreting results.

These analyses identify statistical associations and differences. They do not establish causal relationships.

## 6. MySQL Database and SQL Analysis

MySQL 8.0 was used to organize the healthcare data and perform structured business analysis.

### Database Information

| Attribute             | Value                |
| --------------------- | -------------------- |
| Database              | healthcare_analytics |
| Main table            | patient_admissions   |
| Database platform     | MySQL 8.0            |
| Verified record count | 55,392               |

### SQL Implementation

The project includes SQL scripts for:

- Creating the database schema.
- Creating the patient admissions table.
- Loading and organizing the prepared data.
- Performing aggregate analysis.
- Filtering and grouping records.
- Analyzing medical conditions.
- Examining admission patterns.
- Investigating billing and length of stay.
- Answering healthcare business questions.

### SQL Concepts Used

- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- CASE statements
- JOIN operations
- Subqueries
- Common Table Expressions (CTEs)
- Window functions

The SQL analysis complements Python EDA by answering structured business questions directly from the database.

## 7. Admission Forecasting Using Machine Learning

A separate machine learning workflow was developed to explore daily hospital admission forecasting by medical condition.

### Forecasting Objective

The objective is to estimate daily admission counts for individual medical-condition categories using historical admission patterns.

This is an experimental forecasting task. It is not a clinical prediction system.

### 7.1 Feature Engineering

The forecasting workflow uses time-based and historical features.

| Feature           | Description                           |
| ----------------- | ------------------------------------- |
| Day               | Day of the month                      |
| Month             | Month number                          |
| Year              | Calendar year                         |
| DayOfWeek         | Day of the week                       |
| DayOfYear         | Position within the year              |
| Lag_1             | Previous day's admission count        |
| Lag_7             | Admission count seven days earlier    |
| Lag_14            | Admission count fourteen days earlier |
| Lag_30            | Admission count thirty days earlier   |
| Rolling_Mean_7    | Seven-day rolling average             |
| Rolling_Mean_30   | Thirty-day rolling average            |
| Medical Condition | Encoded medical-condition category    |

### 7.2 Algorithms Evaluated

The following regression algorithms were explored:

1. Ridge Regression
2. Random Forest Regressor
3. HistGradientBoosting Regressor

### 7.3 Model Evaluation

The models were evaluated using:

- Mean Absolute Error (MAE)
- Mean Squared Error (MSE)
- Root Mean Squared Error (RMSE)
- R-squared (R²)

### 7.4 Forecasting Results and Limitations

The model comparison indicated that Ridge Regression achieved the lowest MAE and RMSE among the evaluated models.

However, all evaluated models produced negative R² scores.

A negative R² indicates that the model performed worse than a simple baseline that predicts the mean of the observed target values on the evaluation data.

Therefore:

- The forecasting models are experimental.
- Their predictive performance is not considered reliable.
- The results should not be used for real-world hospital resource planning.
- Further feature engineering, validation, and model improvements are required.

The forecasting workflow demonstrates the application of machine learning, feature engineering, and model evaluation rather than a production-ready prediction solution.

## 8. Power BI Dashboard

Microsoft Power BI was used to build an interactive healthcare analytics dashboard.

The dashboard contains five analytical pages.

### Page 1: Overview

Provides a high-level summary of hospital admission activity and key healthcare indicators.

Purpose:

- Present an overall view of the dataset.
- Display important summary metrics.
- Help users understand the hospital admission landscape.

### Page 2: Patient Demographics

Focuses on patient demographic characteristics.

Purpose:

- Examine age distribution.
- Analyze gender distribution.
- Understand demographic patterns in hospital admissions.

### Page 3: Clinical Analysis

Focuses on medical conditions and admission characteristics.

Purpose:

- Explore medical condition distribution.
- Compare admission patterns across categories.
- Identify frequently represented medical conditions.

### Page 4: Financial Analysis

Focuses on recorded billing information.

Purpose:

- Examine billing amount distributions.
- Compare billing patterns across categories.
- Explore monthly billing trends.

Billing figures should be interpreted as recorded billing amounts, not necessarily collected revenue.

### Page 5: Hospital Operations

Focuses on operational characteristics of hospital admissions.

Purpose:

- Examine admission types.
- Explore length of stay.
- Investigate hospital operational patterns using available fields.

### Dashboard Interactivity

The dashboard uses visual elements and filters to support exploration of the available data.

The Power BI report is maintained at:

`powerbi/Healthcare_Analytics.pbix`

## 9. Key Analytical Areas

The project brings together multiple analytical perspectives:

| Analytical area      | Main business question                                              |
| -------------------- | ------------------------------------------------------------------- |
| Patient Demographics | What demographic patterns appear in hospital admissions?            |
| Medical Conditions   | Which medical conditions are most frequently represented?           |
| Admission Trends     | How do admissions vary over time?                                   |
| Billing Analysis     | How do recorded billing amounts differ across categories?           |
| Length of Stay       | How does hospital stay duration vary?                               |
| Statistical Analysis | Are observed group differences statistically supported?             |
| Forecasting          | Can historical admission patterns support useful daily predictions? |
| SQL Analysis         | What business questions can be answered through structured queries? |

Specific numerical findings should be reported from the validated notebook, SQL outputs, and Power BI report rather than assumed from the project description.

## 10. Project Structure

The repository is organized into the following structure:

```text
Healthcare__Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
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
│   └── 02_healthcare_sql_insights.sql
│
├── src/
│   └── prepare_data.py
│
├── .gitignore
├── README.md
└── requirements.txt
```

The original and processed datasets are excluded from public version control until their privacy and redistribution permissions are established.

## 11. How to Run the Project

### Step 1: Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd Healthcare__Analytics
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

Place an authorized copy of the source dataset in the appropriate local data directory.

Review the data preparation script:

```text
src/prepare_data.py
```

Run it according to its documented input and output paths.

### Step 5: Run the EDA Notebook

Open:

```text
notebooks/01_healthcare_eda.ipynb
```

Run the notebook cells in order.

### Step 6: Run the Forecasting Notebook

Open:

```text
notebooks/02_healthcare_admission_forecasting.ipynb
```

Run the forecasting workflow after preparing the required dataset.

### Step 7: Run the SQL Analysis

Create the database and schema using:

```text
sql/01_create_schema.sql
```

Then execute the analytical queries in:

```text
sql/02_healthcare_sql_insights.sql
```

Configure database connections and data-loading paths according to your local MySQL setup.

### Step 8: Open the Power BI Dashboard

Open:

```text
powerbi/Healthcare_Analytics.pbix
```

If prompted, configure the local data source and refresh the report using an authorized dataset.

## 12. Limitations and Considerations

This project has several important limitations.

1. **Dataset identity:** The generated Patient_ID is a row-level identifier and cannot establish unique patient identities across admissions.
2. **Readmission analysis:** Reliable patient-level readmission analysis is not supported by the available identifiers.
3. **Forecasting performance:** All evaluated forecasting models had negative R² scores, so their predictive performance is inadequate.
4. **Billing interpretation:** Recorded billing amounts should not be treated as confirmed revenue or collected payments.
5. **Operational interpretation:** Available fields do not necessarily establish actual bed occupancy, resource utilization, or staffing levels.
6. **Statistical interpretation:** Statistical associations do not establish causation.
7. **Data privacy:** Healthcare-related information requires careful privacy and access controls.
8. **Dataset generalization:** Findings from this dataset should not automatically be generalized to other hospitals or populations.

## 13. Future Improvements

Potential improvements include:

- Use a properly anonymized and authorized healthcare dataset.
- Obtain a reliable patient-level identifier if readmission analysis is required.
- Improve forecasting features and validation methodology.
- Compare additional forecasting approaches against suitable baseline models.
- Improve model performance before considering operational use.
- Add more detailed hospital operational metrics.
- Improve Power BI reporting and drill-through functionality.
- Develop more comprehensive automated data validation.
- Add reproducible project execution instructions.
- Document validated business insights with supporting metrics.

## 14. Conclusion

Healthcare Operations Analytics demonstrates an end-to-end analytical workflow that combines data preparation, exploratory data analysis, statistical testing, SQL-based business analysis, experimental machine learning, and interactive Power BI reporting.

The project emphasizes the importance of transforming raw data into structured information, interpreting analytical results carefully, and communicating findings through meaningful visualizations.

It also demonstrates that evaluating a model honestly is as important as building it. The negative R² results highlight the limitations of the current forecasting approach and provide clear opportunities for future improvement.

**Project outcome:** A multi-tool healthcare analytics portfolio project demonstrating practical data analytics, database querying, statistical analysis, machine learning experimentation, and dashboard development.

---

*Documentation prepared for the Healthcare Operations Analytics project. Results and interpretations should be updated whenever the underlying dataset, analysis, or model changes.*
