-- CUSTOMER CHURN ANALYSIS
-- Dataset: IBM Telco Customer Churn
-- SQL dialect: SQLite
--
-- Before running:
-- Import WA_Fn-UseC_-Telco-Customer-Churn.csv into SQLite
-- and name the imported table: customer_churn.
--
-- 1. Total customers
SELECT COUNT(*) AS total_customers
FROM customer_churn;

-- 2. Churn distribution and percentage
SELECT Churn,
       COUNT(*) AS customer_count,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customer_churn), 2) AS percentage
FROM customer_churn
GROUP BY Churn;

-- 3. Overall churn rate
SELECT ROUND(
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2
) AS churn_rate_percentage
FROM customer_churn;

-- 4. Churn by contract type
SELECT Contract,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
           AS churn_rate_percentage
FROM customer_churn
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;

-- 5. Churn by tenure group
SELECT CASE
           WHEN CAST(tenure AS INTEGER) <= 12 THEN '0-12 months'
           WHEN CAST(tenure AS INTEGER) <= 24 THEN '13-24 months'
           WHEN CAST(tenure AS INTEGER) <= 48 THEN '25-48 months'
           ELSE '49-72 months'
       END AS tenure_group,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
           AS churn_rate_percentage
FROM customer_churn
GROUP BY tenure_group
ORDER BY tenure_group;

-- 6. Churn by internet service
SELECT InternetService,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
           AS churn_rate_percentage
FROM customer_churn
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;

-- 7. Churn by gender
SELECT gender,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
           AS churn_rate_percentage
FROM customer_churn
GROUP BY gender;

-- 8. Churn by senior citizen status
SELECT SeniorCitizen,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
           AS churn_rate_percentage
FROM customer_churn
GROUP BY SeniorCitizen;

-- 9. Average monthly charges by churn status
SELECT Churn,
       ROUND(AVG(CAST(MonthlyCharges AS REAL)), 2) AS average_monthly_charges
FROM customer_churn
GROUP BY Churn;

-- 10. Average tenure by churn status
SELECT Churn,
       ROUND(AVG(CAST(tenure AS REAL)), 2) AS average_tenure_months
FROM customer_churn
GROUP BY Churn;

-- 11. Churn by payment method
SELECT PaymentMethod,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
           AS churn_rate_percentage
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;

-- 12. Churned customers with monthly charges of 80 or more
SELECT customerID, Contract, tenure, MonthlyCharges, Churn
FROM customer_churn
WHERE Churn = 'Yes'
  AND CAST(MonthlyCharges AS REAL) >= 80
ORDER BY CAST(MonthlyCharges AS REAL) DESC
LIMIT 20;

-- 13. Compare contract and tenure segments
SELECT Contract,
       CASE
           WHEN CAST(tenure AS INTEGER) <= 12 THEN '0-12 months'
           WHEN CAST(tenure AS INTEGER) <= 24 THEN '13-24 months'
           WHEN CAST(tenure AS INTEGER) <= 48 THEN '25-48 months'
           ELSE '49-72 months'
       END AS tenure_group,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM customer_churn
GROUP BY Contract, tenure_group
ORDER BY Contract, tenure_group;

-- 14. Check blank or missing TotalCharges
SELECT COUNT(*) AS blank_total_charges
FROM customer_churn
WHERE TotalCharges IS NULL
   OR TRIM(CAST(TotalCharges AS TEXT)) = '';

-- 15. Preview records
SELECT *
FROM customer_churn
LIMIT 10;
