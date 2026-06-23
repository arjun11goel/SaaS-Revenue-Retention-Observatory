use saas_revenue_retention;

CREATE TABLE telco_customers (
    customer_id VARCHAR(50),

    count_col INT,

    country VARCHAR(100),
    state_name VARCHAR(100),
    city VARCHAR(100),

    zip_code INT,

    lat_long VARCHAR(100),

    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6),

    gender VARCHAR(20),
    senior_citizen VARCHAR(20),

    partner VARCHAR(20),
    dependents VARCHAR(20),

    tenure_months INT,

    phone_service VARCHAR(20),
    multiple_lines VARCHAR(50),

    internet_service VARCHAR(50),

    online_security VARCHAR(50),
    online_backup VARCHAR(50),
    device_protection VARCHAR(50),
    tech_support VARCHAR(50),

    streaming_tv VARCHAR(50),
    streaming_movies VARCHAR(50),

    contract VARCHAR(50),

    paperless_billing VARCHAR(20),

    payment_method VARCHAR(100),

    monthly_charges DECIMAL(10,2),
    total_charges DECIMAL(12,2),

    churn_label VARCHAR(10),
    churn_value INT,

    churn_score INT,
    cltv INT,

    churn_reason VARCHAR(255),

    customer_lifecycle_stage VARCHAR(50),
    revenue_segment VARCHAR(50),
    cltv_segment VARCHAR(50),
    churn_risk_category VARCHAR(50),
    auto_pay_customer VARCHAR(20),
    family_status VARCHAR(50),
    tenure_band VARCHAR(50),
    revenue_risk_flag VARCHAR(50),
    customer_value_matrix VARCHAR(50)
);

SHOW TABLES;

DESCRIBE telco_customers;

SELECT COUNT(*) AS total_rows
FROM telco_customers;

SELECT *
FROM telco_customers
LIMIT 5;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM telco_customers;

SELECT
    MIN(monthly_charges),
    MAX(monthly_charges),
    AVG(monthly_charges)
FROM telco_customers;

