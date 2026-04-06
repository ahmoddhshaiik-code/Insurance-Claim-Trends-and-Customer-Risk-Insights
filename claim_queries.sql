create database insurance_claims;
use insurance_claims;

-- View complete dataset
SELECT * FROM claims;

-- Average claim amount
SELECT AVG(claim) AS avg_claim
FROM claims;

-- Maximum and minimum claim
SELECT MAX(claim) AS highest_claim,
       MIN(claim) AS lowest_claim
FROM claims;

-- Gender-wise average claim
SELECT gender,
       AVG(claim) AS avg_claim
FROM claims
GROUP BY gender;

-- Smoking status wise average claim
SELECT smoker,
       AVG(claim) AS avg_claim
FROM claims
GROUP BY smoker;

-- Diabetic status wise average claim
SELECT diabetic,
       AVG(claim) AS avg_claim
FROM claims
GROUP BY diabetic;

-- Region-wise average claim
SELECT region,
       AVG(claim) AS avg_claim
FROM claims
GROUP BY region;

-- Children-wise average claim
SELECT children,
       AVG(claim) AS avg_claim
FROM claims
GROUP BY children
ORDER BY children;

-- Age group wise average claim
SELECT
CASE
    WHEN age < 30 THEN 'Young'
    WHEN age BETWEEN 30 AND 50 THEN 'Adult'
    ELSE 'Middle Age'
END AS age_group,
AVG(claim) AS avg_claim
FROM claims
GROUP BY
CASE
    WHEN age < 30 THEN 'Young'
    WHEN age BETWEEN 30 AND 50 THEN 'Adult'
    ELSE 'Middle Age'
END;

-- BMI category wise average claim
SELECT
CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
    WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
    ELSE 'Obese'
END AS bmi_category,
AVG(claim) AS avg_claim
FROM claims
GROUP BY
CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
    WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
    ELSE 'Obese'
END;

-- Risk level wise average claim
SELECT
CASE
    WHEN smoker = 'Yes' AND bmi > 30 THEN 'High Risk'
    WHEN blood_pressure > 90 THEN 'Medium Risk'
    ELSE 'Low Risk'
END AS risk_level,
AVG(claim) AS avg_claim
FROM claims
GROUP BY
CASE
    WHEN smoker = 'Yes' AND bmi > 30 THEN 'High Risk'
    WHEN blood_pressure > 90 THEN 'Medium Risk'
    ELSE 'Low Risk'
END;

-- High claim customers
SELECT *
FROM claims
WHERE claim > 30000;

-- Smokers with high claims
SELECT *
FROM claims
WHERE smoker = 'Yes'
AND claim > 30000;

-- Obese customers with high claims
SELECT *
FROM claims
WHERE bmi > 30
AND claim > 20000;

-- Region with highest average claim
SELECT region,
       AVG(claim) AS avg_claim
FROM claims
GROUP BY region
ORDER BY avg_claim DESC;

-- Top 10 highest claims
SELECT *
FROM claims
ORDER BY claim DESC
LIMIT 10;

-- Blood pressure above average
SELECT *
FROM claims
WHERE blood_pressure > (
    SELECT AVG(blood_pressure)
    FROM claims
);

-- Count by age group
SELECT
CASE
    WHEN age < 30 THEN 'Young'
    WHEN age BETWEEN 30 AND 50 THEN 'Adult'
    ELSE 'Middle Age'
END AS age_group,
COUNT(*) AS total_customers
FROM claims
GROUP BY
CASE
    WHEN age < 30 THEN 'Young'
    WHEN age BETWEEN 30 AND 50 THEN 'Adult'
    ELSE 'Middle Age'
END;

-- Count by BMI category
SELECT
CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
    WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
    ELSE 'Obese'
END AS bmi_category,
COUNT(*) AS total_customers
FROM claims
GROUP BY
CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
    WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
    ELSE 'Obese'
END;

-- Count by risk level
SELECT
CASE
    WHEN smoker = 'Yes' AND bmi > 30 THEN 'High Risk'
    WHEN blood_pressure > 90 THEN 'Medium Risk'
    ELSE 'Low Risk'
END AS risk_level,
COUNT(*) AS total_customers
FROM claims
GROUP BY
CASE
    WHEN smoker = 'Yes' AND bmi > 30 THEN 'High Risk'
    WHEN blood_pressure > 90 THEN 'Medium Risk'
    ELSE 'Low Risk'
END;