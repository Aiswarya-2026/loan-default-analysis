create database loan_projects;
use loan_projects;

select * from final_credit_risk ;
SELECT COUNT(*) FROM final_credit_risk ;

#Query1: Overall default rate
SELECT 
    COUNT(*) AS total_loans,
    SUM(loan_status) AS total_defaults,
    ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS default_rate_pct
FROM final_credit_risk;

#Query 2: Default rate by loan grade
SELECT 
    loan_grade,
    COUNT(*) AS total_loans,
    ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS default_rate_pct
FROM final_credit_risk
GROUP BY loan_grade
ORDER BY loan_grade;

#Query 3: Default rate by loan purpose
SELECT 
    loan_intent,
    COUNT(*) AS total_loans,
    ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS default_rate_pct
FROM final_credit_risk
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

#Query 4: Default rate by income band
SELECT 
    income_band,
    COUNT(*) AS total_loans,
    ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS default_rate_pct
FROM final_credit_risk
GROUP BY income_band
ORDER BY default_rate_pct DESC;

#Query 5: Previous default vs. current default
SELECT 
    cb_person_default_on_file AS previous_default,
    COUNT(*) AS total_loans,
    ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS default_rate_pct
FROM final_credit_risk
GROUP BY cb_person_default_on_file;

#Query 6: Risky combinations (grade + loan-to-income)
SELECT 
    loan_grade,
    lti_category,
    COUNT(*) AS total_loans,
    ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS default_rate_pct
FROM final_credit_risk
GROUP BY loan_grade, lti_category
HAVING COUNT(*) >= 50
ORDER BY default_rate_pct DESC
LIMIT 10;
