
# Healthcare Operations Analytics
## Final Hospital Admission Forecasting Report

Report Generated: 2026-12-06

---

## 1. Project Objective

The objective of this forecasting component is to estimate
daily hospital admissions for six medical conditions:

- Arthritis
- Asthma
- Cancer
- Diabetes
- Hypertension
- Obesity

The purpose is to understand hospital admission demand
and support operational planning.

This is an admission-count forecasting task.
It does not predict individual patient diagnoses.

---

## 2. Dataset Information

- Total records: 55,392
- Number of medical conditions: 6
- First admission date: 2019-05-08
- Last admission date: 2024-05-07
- Forecast horizon: 7 days
- Forecast period: 2024-05-08 to 2024-05-14

---

## 3. Machine Learning Models

The following regression algorithms were compared:

1. Ridge Regression
2. Random Forest Regressor
3. Hist Gradient Boosting Regressor

The models were evaluated using:

- Mean Absolute Error (MAE)
- Root Mean Squared Error (RMSE)
- R-squared (R2)

### Model Comparison

                 Model      MAE     RMSE  R2 Score
      Ridge Regression 1.946281 2.490789 -0.003349
         Random Forest 1.965638 2.495356 -0.007032
Hist Gradient Boosting 1.971212 2.501081 -0.011658

### Selected Model

- Model: Ridge Regression
- MAE: 1.9463
- RMSE: 2.4908
- R2: -0.0033

The selected model has the lowest MAE among the
three tested models.

A negative R2 indicates that its test performance
was worse than predicting the test-set mean.

---

## 4. Baseline Comparison

The selected ML model has lower MAE than the Lag 7 baseline.

- Lag 7 Baseline MAE: 2.8203703703703704
- Lag 7 Baseline RMSE: 3.5876588879513474

The baseline comparison is important because a
complex ML model should demonstrate improvement
over a simple previous-week forecasting method.

---

## 5. Forecast Results

### Seven-Day Forecast

      Date Medical Condition  Predicted Admissions
2024-05-08         Arthritis                     5
2024-05-08            Asthma                     5
2024-05-08            Cancer                     5
2024-05-08          Diabetes                     5
2024-05-08      Hypertension                     5
2024-05-08           Obesity                     5
2024-05-09         Arthritis                     5
2024-05-09            Asthma                     5
2024-05-09            Cancer                     5
2024-05-09          Diabetes                     5
2024-05-09      Hypertension                     5
2024-05-09           Obesity                     5
2024-05-10         Arthritis                     5
2024-05-10            Asthma                     5
2024-05-10            Cancer                     5
2024-05-10          Diabetes                     5
2024-05-10      Hypertension                     5
2024-05-10           Obesity                     5
2024-05-11         Arthritis                     5
2024-05-11            Asthma                     5
2024-05-11            Cancer                     5
2024-05-11          Diabetes                     5
2024-05-11      Hypertension                     5
2024-05-11           Obesity                     5
2024-05-12         Arthritis                     5
2024-05-12            Asthma                     5
2024-05-12            Cancer                     5
2024-05-12          Diabetes                     5
2024-05-12      Hypertension                     5
2024-05-12           Obesity                     5
2024-05-13         Arthritis                     5
2024-05-13            Asthma                     5
2024-05-13            Cancer                     5
2024-05-13          Diabetes                     5
2024-05-13      Hypertension                     5
2024-05-13           Obesity                     5
2024-05-14         Arthritis                     5
2024-05-14            Asthma                     5
2024-05-14            Cancer                     5
2024-05-14          Diabetes                     5
2024-05-14      Hypertension                     5
2024-05-14           Obesity                     5

### Condition-wise Forecast Summary

Medical Condition  Predicted Admissions
        Arthritis                    35
           Asthma                    35
           Cancer                    35
         Diabetes                    35
     Hypertension                    35
          Obesity                    35

### Highest Predicted Admission Demand

Could not automatically identify the highest condition. Review the forecast summary table.

These are model-generated estimates, not confirmed
future hospital admissions.

---

## 6. Feature Importance

The following features have the highest measured
permutation importance scores:

                 Feature  Importance  Importance_Std
               DayOfYear    0.636349        0.015792
                   Month    0.568102        0.020369
                     Day    0.007633        0.001244
          Rolling_Mean_7    0.000398        0.000189
Medical Condition_Asthma    0.000138        0.000237

Feature importance indicates predictive usefulness.
It does not establish medical causation.

---

## 7. Model Evaluation and Error Analysis

The project included:

- Model comparison
- Baseline evaluation
- Residual analysis
- Actual versus predicted analysis
- Error analysis by available categories
- Feature importance analysis

These checks help identify model weaknesses and
understand where prediction errors occur.

---

## 8. Limitations

1. The dataset ends on 2024-05-07.
2. The generated forecast covers 2024-05-08 to 2024-05-14.
3. These forecasts cannot represent actual admissions
   in December 2026.
4. The model has not been proven to outperform the
   seasonal baseline unless the comparison confirms it.
5. Forecast accuracy may change when new admission
   patterns or hospital operations are introduced.
6. This model predicts aggregate admission counts,
   not individual patient outcomes.

---

## 9. Business Recommendations

1. Monitor admission patterns by medical condition.
2. Use historical admission trends to support staffing
   and resource planning.
3. Review conditions with consistently high admission demand.
4. Update the forecasting dataset with recent records.
5. Re-evaluate model performance before operational use.

These recommendations are analytical suggestions,
not clinical recommendations.

---

## 10. Future Improvements

- Add more recent hospital admission data.
- Evaluate forecasting performance on new time periods.
- Improve calendar and seasonal features.
- Compare against additional forecasting baselines.
- Integrate forecasting results into a Power BI dashboard.
- Monitor model performance as new data becomes available.

---

## 11. Conclusion

This project demonstrates how healthcare admission data
can be cleaned, analysed, visualized and used for
forecasting hospital admission demand.

The forecasting component provides an additional
analytical perspective alongside EDA, SQL analysis
and Power BI reporting.

The model should be treated as experimental until
it demonstrates reliable performance on recent,
unseen hospital admission data.

---

End of Report.
