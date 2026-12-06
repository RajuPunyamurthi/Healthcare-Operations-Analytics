# Healthcare Operations Analytics – Data Dictionary

## 1. Overview

This document describes the columns, data types, definitions, derived fields, and initial data-quality observations for the Healthcare Operations Analytics project.

The analysis dataset removes the original `Name` field and uses a generated `Patient_ID` instead. This identifier is a row-level identifier and does not establish that multiple records belong to the same real-world patient.

The data dictionary covers:

- Original dataset columns
- Derived and engineered columns
- Data-quality checks
- Important assumptions and limitations

## 2. Original Dataset Columns

The following table describes the source fields retained in the analysis dataset.

| Column | Data Type | Description | Initial Checks |
|---|---|---|---|
| Patient_ID | Text (generated) | Generated row-level pseudonymous identifier | Check uniqueness and missing values |
| Age | Integer | Patient age in years | Check plausible age range |
| Gender | Category | Recorded gender category | Check consistency of category labels |
| Blood Type | Category | Recorded patient blood group | Validate observed categories |
| Medical Condition | Category | Recorded medical condition | Check spelling and category consistency |
| Date of Admission | Date | Date the patient was admitted | Parse as date and validate date range |
| Doctor | Text | Recorded doctor name | Standardize text; use aggregation responsibly |
| Hospital | Text | Recorded hospital name | Standardize whitespace and text consistency |
| Insurance Provider | Category | Recorded insurance provider | Check category consistency |
| Billing Amount | Decimal | Recorded billing amount associated with the admission | Investigate negative and unusually high or low values |
| Room Number | Integer | Recorded room number or identifier | Treat as a categorical identifier when grouping |
| Admission Type | Category | Recorded admission type | Validate observed categories |
| Discharge Date | Date | Date the patient was discharged | Check date validity and ensure it does not precede admission |
| Medication | Category | Recorded medication label | Use for descriptive analysis only |
| Test Results | Category | Recorded test result category | Validate observed categories |
| Length_of_Stay_Days | Integer | Recorded duration of the hospital stay in days | Compare with the duration calculated from admission and discharge dates |

**Note:** The original `Name` field is not included in the analysis dataset. `Patient_ID` is generated for row identification and should not be interpreted as a verified patient identifier.

## 3. Derived and Engineered Columns

Additional columns were created during Python data preparation to support exploratory data analysis and business reporting.

| Column | Description | Purpose |
|---|---|---|
| Calculated_Stay_Days | Difference between discharge date and admission date, measured in calendar days | Calculate length of stay consistently |
| Stay_Mismatch | Indicates whether recorded and calculated stay durations differ | Identify inconsistencies in stay-duration information |
| Age_Group | Groups patients into defined age ranges | Analyse patient demographics by age group |
| Billing_Per_Day | Billing amount divided by calculated length of stay, where the calculation is valid | Analyse billing relative to length of stay |
| Admission_Month | Numeric month extracted from the admission date | Monthly admission analysis |
| Admission_Month_Name | Month name extracted from the admission date | Improve readability in reports |
| Admission_Season | Season assigned using the project's documented seasonal convention | Explore seasonal admission patterns |
| Admission_Weekday | Day of the week on which admission occurred | Analyse weekday admission patterns |
| Long_Stay | Flag identifying admissions that meet the project's defined long-stay threshold | Support long-stay analysis |

### 3.1 Calculation Notes

**Calculated_Stay_Days**

Calculated using the difference between the discharge date and admission date.

```python
Calculated_Stay_Days = (
    Discharge Date - Date of Admission
).days
```

**Stay_Mismatch**

Compares the recorded `Length_of_Stay_Days` with `Calculated_Stay_Days`. A mismatch indicates that the two values are different.

**Billing_Per_Day**

Calculated using:

```python
Billing_Per_Day = Billing Amount / Calculated_Stay_Days
```

This calculation should only be performed when the calculated stay duration is greater than zero. It is a derived billing metric, not a measure of daily revenue or cash collected.

**Long_Stay**

A flag based on the long-stay threshold defined in the data preparation process. The threshold should remain consistent across the notebook, analysis, and dashboard.

## 4. Dataset Quality Summary

The following observations were identified during the initial dataset inspection and preparation.

| Data Quality Check | Observation |
|---|---|
| Original dataset records | 55,500 |
| Processed dataset records | 55,392 |
| Initial exact duplicate check | 534 duplicate source rows observed |
| Missing values | No null values observed in the uploaded original file |
| Admission date range | 2019-05-08 to 2024-05-07 |
| Negative billing amounts | Present in the dataset |
| Patient identifier | Generated row-level identifier |

### 4.1 Duplicate Records

The initial inspection identified 534 exact duplicate source rows.

The original dataset contains 55,500 records, while the processed dataset contains 55,392 records.

The difference in record counts is 108 rows. This difference should not automatically be attributed to the removal of all 534 initially identified duplicate rows. The actual cleaning operations should be checked before making a precise claim about how many records were removed for each reason.

### 4.2 Missing Values

No null values were observed during the initial inspection of the uploaded original dataset.

This observation refers to missing or null values detected during that check. It does not guarantee that every field contains valid or meaningful information.

### 4.3 Negative Billing Amounts

Negative values were identified in the `Billing Amount` column.

Their business meaning is unknown from the available dataset. They could represent adjustments, reversals, corrections, or other billing-related entries.

Therefore, negative values should be investigated rather than automatically classified as invalid.

For financial analysis, the project may use separate measures that explicitly include or exclude non-positive billing values, with the treatment documented.

### 4.4 Date Validation

Admission dates range from 2019-05-08 through 2024-05-07.

The following checks are relevant:

- Admission dates should be valid dates.
- Discharge dates should not precede admission dates.
- Calculated stay duration should be compared with the recorded stay duration.
- Date-derived fields should be generated consistently.

## 5. Important Assumptions and Limitations

1. **Patient identification:** `Patient_ID` is generated for individual rows. It does not prove that repeated records belong to the same patient.

2. **Readmission analysis:** Patient-level readmission or longitudinal history cannot be reliably established using the generated row identifier.

3. **Billing interpretation:** `Billing Amount` represents the recorded amount in the dataset. It should not automatically be interpreted as collected revenue or final payment.

4. **Negative billing:** Negative billing amounts require business-context investigation before being classified or removed.

5. **Room number:** `Room Number` identifies a room or room number in the dataset. Its frequency alone cannot establish room occupancy, capacity, or utilization.

6. **Medication:** Medication values support descriptive analysis. They do not establish treatment effectiveness or clinical outcomes.

7. **Test results:** Test result categories support descriptive analysis only. They do not provide enough clinical context to make medical conclusions.

8. **Seasonal analysis:** The season labels follow the seasonal convention selected during data preparation. They should not be treated as evidence of local climate effects.

9. **Length of stay:** Recorded and calculated stay durations may differ. Such differences should be investigated rather than silently treated as errors.

## 6. File Information

| Item | Details |
|---|---|
| Project | Healthcare Operations Analytics |
| Original dataset | 55,500 records |
| Processed dataset | 55,392 records |
| Processed file | `data/processed/healthcare_anonymized.csv` |
| Main EDA notebook | `notebooks/01_healthcare_eda.ipynb` |
| Forecasting notebook | `notebooks/02_healthcare_admission_forecasting.ipynb` |
| Data preparation script | `src/prepare_data.py` |
| Database | `healthcare_analytics` |
| Main SQL table | `patient_admissions` |

## 7. Conclusion

This data dictionary provides a reference for understanding the healthcare dataset used in the project. It documents the original fields, engineered features, initial quality observations, and analytical limitations.

It supports consistent interpretation of the data across Python EDA, SQL analysis, machine learning experiments, and Power BI dashboard development.

The documented assumptions should be considered whenever findings are interpreted or presented.