# Loan Default Risk Analysis

## Problem
Which borrowers are most likely to default, and how can a bank reduce losses?

## Dataset
Kaggle Credit Risk dataset: 32,409 loans after cleaning (12 original columns, 7 added).

## Tools
Python (pandas, matplotlib, seaborn), MySQL, Power BI

## Process
1. **Cleaning (pandas):** removed duplicates and impossible values (age > 100, employment > 60 years), filled missing values with the median.
2. **Feature engineering:** age band, income band, loan-to-income category, employment group.
3. **SQL analysis (MySQL):** default rate by grade, purpose, income band, previous default and grade + loan-to-income combinations.
4. **Risk segmentation:** rule-based score grouping borrowers into Low, Medium and High risk.
5. **Dashboard (Power BI):** 3 pages: Overview, Risk Drivers, Risk Segments.

## Key Findings
- Default rate rises from about 10% (grade A) to about 98% (grade G), with the sharpest jump at grade D.
- Loans above 30% of income default at 70.4%, versus 22.0% for the 20-30% group.
- Lower income means higher default: 52.4% for incomes under 25K versus 9.6% above 100K.
- Debt consolidation, medical and home improvement loans have the highest default rates.
- Risk segments: Low 5.6%, Medium 13.4%, High 66.0% default.
- The High-risk segment is about 22% of loans but about two-thirds of all defaults.

## Recommendations
- Add extra review or a cap for loans above 30% of income, even for grade A and B borrowers.
- Apply stricter checks to the High-risk segment and fast-track Low-risk borrowers.
- Do not rely on loan grade alone.

## Dashboard
![Overview](screenshots/dashboard_overview.png)
![Risk Drivers](screenshots/dashboard_risk_drivers.png)
![Risk Segments](screenshots/dashboard_risk_segments.png)

## Charts
![Default by grade](screenshots/default_by_grade.png)
![Default by loan-to-income](screenshots/default_by_lti.png)

## Limitations
The risk score is rule-based and was tested on the same data it was built from, so real-world performance may be lower. Next step: logistic regression tested on unseen data.

## Repository Structure
- `data/`: raw, cleaned and final datasets
- `sql/`: analysis queries
- `notebooks/`: cleaning, feature engineering and EDA
- `dashboard/`: Power BI file
- `screenshots/`: charts and dashboard images
