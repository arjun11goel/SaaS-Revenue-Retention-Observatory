# SaaS Revenue & Retention Observatory

End-to-end Executive Intelligence analytics platform for SaaS revenue growth, customer retention, subscription performance, cohort analytics and churn risk monitoring.

Tech Stack: Python | Pandas | SQL (MySQL) | Power BI | DAX

<img src="./screenshots/dashboard.gif" width="100%">

## Project Overview

Subscription businesses often face a common challenge: revenue growth slows down when customer churn increases. While acquiring new customers is expensive, retaining existing customers is usually more profitable. However, identifying which customers are at risk, which segments generate the highest revenue, and where retention efforts should be focused is often difficult without a centralized analytics framework.

This project was developed to simulate a real-world SaaS executive intelligence platform that helps business leaders monitor revenue performance, customer retention, subscription health, customer lifetime value, and churn risk from a single dashboard environment.

Using customer subscription company data, the project combines SQL analytics, Python-based feature engineering, and Power BI visualization to answer critical business questions which result in a five-page executive analytics solution designed to transform raw customer data into actionable business intelligence.

---

## Business Problem

Customer churn directly impacts recurring revenue, customer lifetime value, and overall business profitability.

Several questions needed to be answered:

- Which subscription plans generate the majority of revenue?
- Which customer groups are creating the greatest churn risk?
- Which payment methods are associated with customer loss?
- Which lifecycle stages require retention intervention?
- Which cohorts produce the strongest long-term value?

Without these answers, retention initiatives become reactive instead of strategic.

The objective of this project was to create an executive-level analytics platform capable of identifying revenue drivers, churn risks, customer value opportunities, and retention priorities.

---

## Dashboard Overview

### Executive Observatory

Provides a high-level overview of customer base health, revenue performance, churn exposure, customer value distribution, and strategic customer segments.

<img width="1280" height="722" alt="Executive Observatory" src="https://github.com/user-attachments/assets/48fc8213-0770-4848-80ea-1e661d3c7129" />

Key metrics include:

- Total Customers
- MRR
- ARR
- Churn Rate
- Average CLTV
- Average Tenure
- Revenue at Risk
- Retention Rate

This page acts as the executive control center for the entire platform.

##

### Revenue Intelligence

Designed to identify the strongest revenue contributors and revenue concentration risks.

<img width="1277" height="720" alt="Revenue Intelligence" src="https://github.com/user-attachments/assets/64c2d005-e1fc-4158-af3a-16ac48fa7105" />

Analysis includes:

- Revenue by Customer Segment
- Revenue by Subscription Contract
- Revenue by Internet Service
- Revenue Opportunity Matrix
- Revenue Driver Ranking

The purpose of this page is to understand where revenue originates and where growth opportunities exist.

##

### Customer Intelligence

Focuses on customer value, customer segmentation, lifecycle distribution, and behavioral patterns.

<img width="1280" height="722" alt="Customer Intelligence" src="https://github.com/user-attachments/assets/cb56ad69-fe4a-4aec-b426-5d4fb6c2e120" />

Analysis includes:

- Customer Lifecycle Mix
- Customer Value Matrix
- Auto-Pay Customer Analysis
- Customer Value Distribution
- Customer Segment Opportunity Matrix

This page helps identify high-value customer groups and opportunities to increase customer lifetime value.

##

### Retention Observatory

Dedicated to churn analysis and retention strategy.

<img width="1277" height="726" alt="Retention Observatory" src="https://github.com/user-attachments/assets/789da617-7b33-4043-a0ef-6b026c992055" />

Analysis includes:

- Churn by Internet Service
- Churn by Contract Type
- Churn by Payment Method
- Revenue Exposure Analysis
- Retention Funnel
- Churn Risk Distribution

The objective is to pinpoint exactly where customer losses occur and where retention actions should be prioritized.

##

### Cohort & Lifecycle Analytics

Examines customer performance across lifecycle stages and tenure cohorts.

<img width="1281" height="717" alt="Cohort and Lifecycle Analytics" src="https://github.com/user-attachments/assets/ece096bc-ba78-4331-a3f3-4fc1315b20c1" />

Analysis includes:

- Lifecycle Progression Heatmap
- Cohort Retention Leaderboard
- Cohort Revenue vs Churn Matrix
- Lifecycle Revenue Leadership Analysis

This page helps explain long-term customer behavior and identifies the most valuable cohorts.

--- 

## Executive Summary of Findings

The analysis revealed several important business patterns.

- Revenue Concentration
- Month-to-Month customers contribute 56.4% of total revenue.
- Fiber Optic customers contribute 62.1% of total revenue.
- Enterprise customers contribute 38.9% of overall revenue.

Although these groups generate the largest revenue share, they also represent significant business risk because many belong to segments with elevated churn rates.

### Churn Risk

- Overall churn rate is 26.54%.
- New customers churn at 47.44%.
- Month-to-Month customers churn at 42.71%.
- Fiber Optic customers churn at 41.89%.
- Electronic Check customers churn at 45.29%.

These findings indicate that customer churn is concentrated within specific behavioral segments rather than evenly distributed across the customer base.

### Customer Value

- VIP customers achieve an average CLTV of 5,819.81.
- Loyal customers contribute the largest revenue share.
- Retention Target customers represent the largest customer segment.
- Auto-Pay customers exhibit significantly lower churn than non-Auto-Pay customers.

This suggests that customer value and retention are strongly linked to payment behavior and customer tenure.

### Cohort Performance

- Customers with 49–72 months tenure demonstrate:
- 90.49% retention
- Highest revenue contribution
- Highest customer lifetime value
- Customers with 0–6 months tenure experience:
- Highest churn rates
- Lowest retention levels

The first six months of the customer lifecycle emerge as the most critical retention period.

---

## Key Business Insights

### Insight 1 — Revenue Depends Heavily on Short-Term Contracts

- More than half of total revenue originates from Month-to-Month customers.

- While this drives flexibility for customers, it also exposes the business to elevated churn risk because these customers can leave without long-term commitment.

### Insight 2 — Fiber Customers Are Both the Largest Opportunity and Largest Risk

- Fiber customers generate over 62% of revenue but also exhibit the highest churn rate among service categories.

- This segment represents the largest retention opportunity in the business.

### Insight 3 — Payment Behavior Predicts Churn

- Electronic Check users demonstrate substantially higher churn than customers using automatic payment methods.

- Payment method appears to be an early indicator of customer disengagement.

### Insight 4 — Early Lifecycle Retention Is Critical

- Customers within their first six months exhibit the highest churn levels.

- Improving onboarding, engagement, and customer support during this period would likely produce the largest retention gains.

### Insight 5 — Long-Term Customers Create Disproportionate Value

Customers retained beyond four years generate:

- Higher retention
- Higher CLTV
- Higher revenue contribution

The value of retaining customers compounds significantly over time.

---

## Business Recommendations

## Short-Term Actions (0–3 Months)

### Increase Auto-Pay Adoption

Encourage customers to switch from Electronic Check payments to automated payment methods through incentives and simplified enrollment processes.

Expected benefit:

- Lower churn risk
- Improved customer convenience
- Higher retention

### Focus Retention Campaigns on Fiber Customers

Develop targeted retention programs for Fiber subscribers because they contribute the majority of revenue while experiencing elevated churn.

Expected benefit:

- Revenue protection
- Reduced customer loss


## Medium-Term Actions (3–12 Months)
### Convert Month-to-Month Customers into Annual Plans

Offer contract upgrade incentives such as discounts, loyalty benefits, or bundled services.

Expected benefit:

- Improved customer commitment
- More predictable recurring revenue


### Strengthen New Customer Onboarding

Create structured onboarding journeys for customers during their first six months.

Expected benefit:

- Reduced early churn
- Increased retention


## Long-Term Actions (12+ Months)
### Develop CLTV-Based Retention Programs

Use customer lifetime value segmentation to prioritize retention investments toward VIP and High-Value customers.

Expected benefit:

- Improved retention ROI
- Increased profitability


### Predictive Churn Monitoring

Extend this project by integrating machine learning models capable of identifying churn probability before customer cancellation occurs.

Expected benefit:

- Proactive retention
- Revenue preservation

---

## Data Processing & Analytics Workflow
### Python Feature Engineering

Performed extensive data preparation using Pandas:

- Data cleaning
- Missing value validation
- Feature engineering
- Customer segmentation
- Revenue segmentation
- CLTV segmentation
- Customer value matrix creation
- Churn risk categorization
- Lifecycle stage creation
- Tenure band creation

### Output files:

- telco_cleaned.csv
- telco_featured.csv

---

## MySQL Analytics

SQL analysis was organized into dedicated modules:

### 01_database_setup.sql

Database and table creation.

### 02_data_validation.sql

Data quality checks and KPI validation.

### 03_revenue_analysis.sql

Revenue analysis across customer dimensions.

### 04_customer_segmentation.sql

Customer value and segmentation analysis.

### 05_cohort_analysis.sql

Lifecycle and tenure cohort performance analysis.

### 06_advanced_sql.sql

Window functions and ranking analysis.

---

## Power BI Development

Built an executive intelligence platform using:

### DAX Measures

Examples include:

- MRR
- ARR
- Churn Rate
- Retention Rate
- Average CLTV
- Revenue at Risk
- Auto-Pay Adoption %
- Cohort KPIs
- Revenue Percentage
- Customer Percentage
- Dashboard Design Principles
- Executive-first storytelling
- Consistent dark theme
- Interactive navigation
- Cross-filtering
- Business-focused metrics
- Minimal visual clutter

---

## Dataset Information
### Source Dataset:

IBM Telco Customer Churn Dataset

### Dataset Size:

- 7,043 Customers
- 40+ Original Variables
- Additional Engineered Features

### Major Data Categories:

- Customer Demographics
- Subscription Information
- Revenue Metrics
- Contract Information
- Payment Behavior
- Churn Indicators
- Customer Lifetime Value

---

## Project Structure

```text
SaaS-Revenue-Retention-Observatory/
│
├── data/
│   ├── raw/
│   │   └── Telco_customer_churn.csv
│   │
│   └── processed/
│       ├── telco_cleaned.csv
│       └── telco_featured.csv
│
├── notebooks/
│   ├── 01_data_quality_audit.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_executive_kpi_analysis.ipynb
│   └── 04_feature_engineering.ipynb
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_validation.sql
│   ├── 03_revenue_analysis.sql
│   ├── 04_customer_segmentation.sql
│   ├── 05_cohort_analysis.sql
│   └── 06_advanced_sql.sql
│
├── dashboard/
│   └── SaaS_Revenue_Retention_Observatory.pbix
│
├── screenshots/
│   ├── executive_observatory.png
│   ├── revenue_intelligence.png
│   ├── customer_intelligence.png
│   ├── retention_observatory.png
│   ├── cohort_lifecycle_analytics.png
│   └── dashboard.gif
│
└── README.md
```

---

## Overall Business Impact

This project demonstrates how analytics can move beyond reporting and support business decision-making.

The platform successfully identifies:

- Revenue concentration risks
- Customer churn drivers
- High-value customer segments
- Retention priorities
- Long-term customer value patterns

The resulting insights provide a clear roadmap for improving retention, protecting revenue, and increasing customer lifetime value.

---

## Contact & Feedback

Arjun Goel

Email: arjun11goel@gmail.com

LinkedIn: https://www.linkedin.com/in/arjun11goel
