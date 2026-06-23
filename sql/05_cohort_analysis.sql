use saas_revenue_retention;

/*
========================================================
PROJECT: SaaS Revenue & Retention Observatory

FILE: 05_cohort_analysis.sql

PURPOSE:
Tenure-based cohort analysis for customer
retention, revenue contribution and lifetime value.

BUSINESS QUESTIONS:

1. Which cohorts generate most revenue?
2. Which cohorts have highest churn?
3. Which cohorts create highest CLTV?
4. Which cohorts should retention teams focus on?
5. How does customer value evolve with tenure?

========================================================
*/

-- cohort distribution

SELECT
    tenure_band,
    COUNT(*) AS customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM telco_customers),
        2
    ) AS customer_pct
FROM telco_customers
GROUP BY tenure_band
ORDER BY customers DESC;

-- revenue by cohort

SELECT
    tenure_band,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(monthly_charges),2) AS avg_revenue
FROM telco_customers
GROUP BY tenure_band
ORDER BY revenue DESC;

-- churn by cohort

SELECT
    tenure_band,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned_customers,
    ROUND(
        SUM(churn_value) * 100.0 /
        COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY tenure_band
ORDER BY churn_rate_pct DESC;

-- cltv by cohort

SELECT
    tenure_band,
    ROUND(AVG(cltv),2) AS avg_cltv,
    ROUND(SUM(monthly_charges),2) AS revenue
FROM telco_customers
GROUP BY tenure_band
ORDER BY avg_cltv DESC;

-- revenue at risk by cohort

SELECT
    tenure_band,
    ROUND(
        SUM(
            CASE
                WHEN churn_label = 'Yes'
                THEN monthly_charges
                ELSE 0
            END
        ),
        2
    ) AS revenue_at_risk
FROM telco_customers
GROUP BY tenure_band
ORDER BY revenue_at_risk DESC;

-- cohort retention rate

SELECT
    tenure_band,
    COUNT(*) AS customers,
    SUM(churn_value) AS churned,
    ROUND(
        (COUNT(*) - SUM(churn_value))
        * 100.0 /
        COUNT(*),
        2
    ) AS retention_rate_pct
FROM telco_customers
GROUP BY tenure_band
ORDER BY retention_rate_pct DESC;

-- cohort value evolution

SELECT
    tenure_band,
    ROUND(AVG(monthly_charges),2) AS avg_revenue,
    ROUND(AVG(cltv),2) AS avg_cltv,
    COUNT(*) AS customers
FROM telco_customers
GROUP BY tenure_band
ORDER BY avg_cltv DESC;

-- cohort revenue ranking

SELECT
    tenure_band,
    ROUND(SUM(monthly_charges),2) AS revenue,
    RANK() OVER(
        ORDER BY SUM(monthly_charges) DESC
    ) AS revenue_rank
FROM telco_customers
GROUP BY tenure_band;

-- cohort cltv ranking

SELECT
    tenure_band,
    ROUND(AVG(cltv),2) AS avg_cltv,
    DENSE_RANK() OVER(
        ORDER BY AVG(cltv) DESC
    ) AS cltv_rank
FROM telco_customers
GROUP BY tenure_band;

-- executive cohort summary

SELECT
    tenure_band,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv,
    ROUND(
        SUM(churn_value) * 100.0 /
        COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY tenure_band
ORDER BY revenue DESC;