use saas_revenue_retention;

/*
========================================================
PROJECT: SaaS Revenue & Retention Observatory

FILE: 04_customer_segmentation.sql

PURPOSE:
Customer segmentation and value analysis.

BUSINESS QUESTIONS:

1. Which lifecycle stages generate most value?
2. Which family segments are most valuable?
3. Which tenure groups contribute most revenue?
4. Which customer groups have highest CLTV?
5. Which segments deserve retention investment?

========================================================
*/

-- customer distribution

SELECT
    customer_lifecycle_stage,
    COUNT(*) AS customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM telco_customers),
        2
    ) AS customer_pct
FROM telco_customers
GROUP BY customer_lifecycle_stage
ORDER BY customers DESC;

-- revenue by lifecycle stage

SELECT
    customer_lifecycle_stage,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv
FROM telco_customers
GROUP BY customer_lifecycle_stage
ORDER BY revenue DESC;

-- family segment analysis

SELECT
    family_status,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv
FROM telco_customers
GROUP BY family_status
ORDER BY revenue DESC;

-- tenure band analysis

SELECT
    tenure_band,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv
FROM telco_customers
GROUP BY tenure_band
ORDER BY customers DESC;

-- cltv segment analysis

SELECT
    cltv_segment,
    COUNT(*) AS customers,
    ROUND(AVG(cltv),2) AS avg_cltv,
    ROUND(SUM(monthly_charges),2) AS revenue
FROM telco_customers
GROUP BY cltv_segment
ORDER BY avg_cltv DESC;

-- revenue segment analysis

SELECT
    revenue_segment,
    COUNT(*) AS customers,
    ROUND(AVG(monthly_charges),2) AS avg_monthly_revenue,
    ROUND(SUM(monthly_charges),2) AS total_revenue
FROM telco_customers
GROUP BY revenue_segment
ORDER BY total_revenue DESC;

-- customer value matrix distribution

SELECT
    customer_value_matrix,
    COUNT(*) AS customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM telco_customers),
        2
    ) AS customer_pct
FROM telco_customers
GROUP BY customer_value_matrix
ORDER BY customers DESC;

-- customer value matrix business overview

SELECT
    customer_value_matrix,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue,
    ROUND(AVG(cltv),2) AS avg_cltv
FROM telco_customers
GROUP BY customer_value_matrix
ORDER BY revenue DESC;

-- high value customer analysis

SELECT
    cltv_segment,
    revenue_segment,
    COUNT(*) AS customers,
    ROUND(SUM(monthly_charges),2) AS revenue
FROM telco_customers
GROUP BY cltv_segment, revenue_segment
ORDER BY revenue DESC;

-- segment profitability ranking

SELECT
    customer_lifecycle_stage,
    ROUND(SUM(monthly_charges),2) AS revenue,
    RANK() OVER(
        ORDER BY SUM(monthly_charges) DESC
    ) AS revenue_rank
FROM telco_customers
GROUP BY customer_lifecycle_stage;