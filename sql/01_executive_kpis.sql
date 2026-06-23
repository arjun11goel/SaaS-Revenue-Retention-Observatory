USE saas_revenue_retention;

/*
========================================================
PROJECT: SaaS Revenue & Retention Observatory

FILE: 01_executive_kpis.sql

PURPOSE:
Executive KPI calculations for leadership reporting.

KPIs:
1. Total Customers
2. MRR
3. ARR
4. Churn Rate
5. Retention Rate
6. Revenue At Risk
7. Average Tenure
8. Average CLTV
========================================================
*/

-- KPI 1: Total Customers

SELECT
    COUNT(*) AS total_customers
FROM telco_customers;

-- KPI 2: Monthly Recurring Revenue

SELECT
    ROUND(SUM(monthly_charges),2) AS mrr
FROM telco_customers;

-- KPI 3: Annual Recurring Revenue

SELECT
    ROUND(SUM(monthly_charges) * 12,2) AS arr
FROM telco_customers;

-- KPI 4: Churn Rate

SELECT
    ROUND(
        SUM(churn_value) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers;

-- KPI 5: Retention Rate

SELECT
    ROUND(
        (COUNT(*) - SUM(churn_value))
        * 100.0
        / COUNT(*),
        2
    ) AS retention_rate_pct
FROM telco_customers;

-- KPI 6: Revenue At Risk

SELECT
    ROUND(
        SUM(monthly_charges),
        2
    ) AS revenue_at_risk
FROM telco_customers
WHERE churn_label = 'Yes';

-- KPI 7: Average Tenure

SELECT
    ROUND(
        AVG(tenure_months),
        2
    ) AS avg_tenure_months
FROM telco_customers;

-- KPI 8: Average Customer Lifetime Value

SELECT
    ROUND(
        AVG(cltv),
        2
    ) AS avg_cltv
FROM telco_customers;

-- KPI 9: Average Revenue Per Customer

SELECT
    ROUND(
        AVG(monthly_charges),
        2
    ) AS avg_revenue_per_customer
FROM telco_customers;

/*
Executive KPI Summary

These KPIs provide a high-level view of:

- Customer Base Size
- Recurring Revenue Performance
- Customer Retention Health
- Revenue Exposure
- Customer Value

Used for:
CEO Dashboard
Board Reporting
Executive Performance Tracking
*/