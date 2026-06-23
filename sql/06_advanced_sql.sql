use saas_revenue_retention;

/*
========================================================
PROJECT: SaaS Revenue & Retention Observatory

FILE: 06_advanced_sql.sql

PURPOSE:
Showcase advanced SQL techniques used in
business analytics environments.

TOPICS:
1. CTE
2. ROW_NUMBER()
3. RANK()
4. DENSE_RANK()
5. NTILE()
6. Revenue Concentration Analysis

========================================================
*/

-- top revenue customers

SELECT
    customer_id,
    monthly_charges,
    cltv,
    ROW_NUMBER() OVER(
        ORDER BY monthly_charges DESC
    ) AS revenue_rank
FROM telco_customers
LIMIT 20;

-- revenue segment ranking

SELECT
    revenue_segment,
    ROUND(SUM(monthly_charges),2) AS revenue,
    RANK() OVER(
        ORDER BY SUM(monthly_charges) DESC
    ) AS revenue_rank
FROM telco_customers
GROUP BY revenue_segment;

-- cltv ranking

SELECT
    cltv_segment,
    ROUND(AVG(cltv),2) AS avg_cltv,
    DENSE_RANK() OVER(
        ORDER BY AVG(cltv) DESC
    ) AS cltv_rank
FROM telco_customers
GROUP BY cltv_segment;

-- customer quartiles

SELECT
    customer_id,
    monthly_charges,
    NTILE(4) OVER(
        ORDER BY monthly_charges DESC
    ) AS revenue_quartile
FROM telco_customers;

-- revenue concentration analysis

WITH segment_revenue AS
(
    SELECT
        revenue_segment,
        SUM(monthly_charges) AS revenue
    FROM telco_customers
    GROUP BY revenue_segment
)

SELECT
    revenue_segment,
    ROUND(revenue,2) AS revenue,
    ROUND(
        revenue * 100.0 /
        SUM(revenue) OVER(),
        2
    ) AS revenue_pct
FROM segment_revenue
ORDER BY revenue DESC;

-- high value customer at risk

SELECT
    customer_id,
    cltv,
    monthly_charges,
    customer_value_matrix
FROM telco_customers
WHERE customer_value_matrix = 'Protect Immediately'
ORDER BY cltv DESC
LIMIT 20;