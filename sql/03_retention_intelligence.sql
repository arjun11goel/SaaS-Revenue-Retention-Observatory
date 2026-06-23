use saas_revenue_retention;

/*
========================================================
PROJECT: SaaS Revenue & Retention Observatory

FILE: 03_retention_intelligence.sql

PURPOSE:
Analyze customer churn behavior and identify
high-risk customer segments.

BUSINESS QUESTIONS:

1. Which contracts churn most?
2. Which services churn most?
3. Which payment methods churn most?
4. Which customer segments are at risk?
5. Which revenue groups should retention teams target?

========================================================
*/

-- churn by contract

SELECT
    contract,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY contract
ORDER BY churn_rate_pct DESC;

-- churn by internet service

SELECT
    internet_service,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY internet_service
ORDER BY churn_rate_pct DESC;

-- churn by payment method

SELECT
    payment_method,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;

-- churn by revenue segment
SELECT
    revenue_segment,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY revenue_segment
ORDER BY churn_rate_pct DESC;

-- churn by lifecycle stage
SELECT
    customer_lifecycle_stage,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY customer_lifecycle_stage
ORDER BY churn_rate_pct DESC;

-- churn by cltv segment
SELECT
    cltv_segment,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY cltv_segment
ORDER BY churn_rate_pct DESC;

-- churn by auto pay customer

SELECT
    auto_pay_customer,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY auto_pay_customer
ORDER BY churn_rate_pct DESC;

-- customer value matrix risk

SELECT
    customer_value_matrix,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY customer_value_matrix
ORDER BY churn_rate_pct DESC;

-- churn revenue impact

SELECT
    customer_value_matrix,
    ROUND(SUM(monthly_charges),2) AS revenue,
    SUM(churn_value) AS churned_customers
FROM telco_customers
GROUP BY customer_value_matrix
ORDER BY revenue DESC;