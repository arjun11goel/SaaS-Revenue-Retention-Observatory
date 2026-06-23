use saas_revenue_retention;

/*
========================================================
PROJECT: SaaS Revenue & Retention Observatory

FILE: 02_revenue_intelligence.sql

PURPOSE:
Analyze revenue drivers and identify
high-value customer segments.

BUSINESS QUESTIONS:

1. Which contracts generate most revenue?
2. Which services drive revenue?
3. Which payment methods drive revenue?
4. Which customer segments are most profitable?
5. Where is revenue concentrated?

========================================================
*/

-- Revenue by Contract

SELECT
    contract,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(
        SUM(monthly_charges) * 100 /
        (SELECT SUM(monthly_charges)
         FROM telco_customers),
        2
    ) AS revenue_pct
FROM telco_customers
GROUP BY contract
ORDER BY revenue DESC;

-- Revenue by Internet Service

SELECT
    internet_service,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(
        SUM(monthly_charges) * 100 /
        (SELECT SUM(monthly_charges)
         FROM telco_customers),
        2
    ) AS revenue_pct
FROM telco_customers
GROUP BY internet_service
ORDER BY revenue DESC;

-- Revenue by Payment Method

SELECT
    payment_method,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(
        SUM(monthly_charges) * 100 /
        (SELECT SUM(monthly_charges)
         FROM telco_customers),
        2
    ) AS revenue_pct
FROM telco_customers
GROUP BY payment_method
ORDER BY revenue DESC;

-- Revenue by Revenue Segment

SELECT
    revenue_segment,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(monthly_charges),2) AS avg_revenue
FROM telco_customers
GROUP BY revenue_segment
ORDER BY revenue DESC;

-- Revenue by Customer Lifecycle Stage

SELECT
    customer_lifecycle_stage,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(monthly_charges),2) AS avg_revenue
FROM telco_customers
GROUP BY customer_lifecycle_stage
ORDER BY revenue DESC;

-- Revenue by CLTV Segment

SELECT
    cltv_segment,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv
FROM telco_customers
GROUP BY cltv_segment
ORDER BY revenue DESC;

-- Revenue by Auto Pay Customer

SELECT
    auto_pay_customer,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(monthly_charges),2) AS avg_revenue
FROM telco_customers
GROUP BY auto_pay_customer;

-- Revenue Risk Analysis

SELECT
    revenue_risk_flag,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue
FROM telco_customers
GROUP BY revenue_risk_flag
ORDER BY revenue DESC;

-- Revenue by Customer Value Matrix

SELECT
    customer_value_matrix,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv
FROM telco_customers
GROUP BY customer_value_matrix
ORDER BY revenue DESC;

/*
Revenue Intelligence Insights

1. Month-to-Month contracts generate the highest revenue.
2. Fiber Optic services drive most recurring revenue.
3. Electronic Check customers contribute the largest revenue share.
4. Revenue is concentrated among Premium and Enterprise customers.
5. Revenue Risk customers represent critical retention opportunities.
6. Customer Value Matrix identifies segments requiring protection.
*/

SELECT DISTINCT customer_value_matrix
FROM telco_customers;