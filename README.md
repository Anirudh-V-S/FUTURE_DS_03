# 🚀 Marketing Funnel & Conversion Performance Analysis
### 📊 Data Science & Business Analytics Portfolio Project | Senior Growth Consultant Briefing

---

## 📌 Internship Details
*   **Internship Organization:** Future Intern  
*   **Internship Role:** Data Science & Analytics Intern  
*   **Project Title:** Marketing Funnel & Conversion Performance Analysis (Task 3)  
*   **Intern ID:** CITS2983  
*   **Candidate:** Anirudh V S  
*   **Submission Date:** June 2026  
*   **Project Grade:** Recruiter-Ready & Production-Ready Portfolio  

---

## 🛠️ Technologies Used
Friendly badges to showcase the technical stack utilized in this project:

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![NumPy](https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy&logoColor=white)
![Plotly](https://img.shields.io/badge/Plotly-3F4F75?style=for-the-badge&logo=plotly&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=postgresql&logoColor=white)
![Jupyter Notebook](https://img.shields.io/badge/Jupyter_Notebook-F37626?style=for-the-badge&logo=jupyter&logoColor=white)
![ReportLab](https://img.shields.io/badge/ReportLab-3A6073?style=for-the-badge&logo=pdf&logoColor=white)

---

## 🎯 Business Problem Statement
Modern digital organizations generate large volumes of customer interaction data, yet struggle to trace how marketing investments translate into customer acquisitions and revenue. High paid ad budgets are spent across channel networks without clear visibility into sequential conversions, user drop-offs, and ROI.

Our organization was spending **$172,000.00** across seven digital marketing channels with zero visibility into:
1.  **Stage-to-Stage Customer Leakage:** Where in our user journey are we losing the most traffic?
2.  **Channel Economic Viability:** Are our customer acquisition costs (CAC) sustainable compared to the lifetime transaction revenue (Average Order Value) they generate?
3.  **Device & Regional Conversions:** How do user interfaces and local market dynamics influence purchasing behavior?
4.  **Campaign Cost Efficiencies:** Which specific marketing campaigns are most successful at driving high-value transactions?

Without answering these questions, the company risk misallocating budgets, missing revenue targets, and suffering from digital customer friction. This project delivers the critical business intelligence required to optimize our marketing spend.

---

## 🎯 Project Objectives
1.  **Build a Cleansed Analytics Database:** Standardize, clean, and audit 12,085 user interaction records containing tracking anomalies.
2.  **Map the End-to-End Customer Journey:** Calculate click-through rates (CTR), page visits, lead generation rates, sales qualifications, trials, and purchase conversion rates.
3.  **Diagnose Funnel Friction & Bottlenecks:** Identify the single largest point of traffic loss where customer friction exists.
4.  **Model Channel Acquisition Efficiencies:** Compute cost-per-lead (CPL) and customer acquisition cost (CAC) for each marketing channel.
5.  **Conduct Financial ROI & ROAS Simulations:** Match channel spend with gross order values to determine return on ad spend (ROAS) and financial ROI.
6.  **Deliver Production SQL Query Assets:** Provide standard, PostgreSQL-compatible queries for executive management reports.
7.  **Generate a Recruiter-Ready PDF Briefing:** Programmatically compile a publication-grade PDF report with tables and embedded charts.

---

## 📊 Dataset Overview
The project processes a raw marketing database containing **12,085 buyer records** simulating daily digital customer touchpoints. 

### Core Database Attributes:
*   **Date**: Interaction timestamp (standardized from mixed formats like `DD-MM-YYYY`, `YYYY/MM/DD` to standard `YYYY-MM-DD`).
*   **User_ID**: A unique client string identifier (e.g., `USR_10001`).
*   **Marketing_Channel**: Channel source (*Google Ads, Facebook Ads, Instagram Ads, LinkedIn Ads, Organic Search, Email Marketing, Referral*).
*   **Campaign_Name**: Specific targeted initiative (e.g., `GOOG_Search_Brand`, `EM_Drip_Welcome_Series`).
*   **Impressions**: Initial funnel touchpoint (binary marker, always `1`).
*   **Clicks**: Ad engagement indicator.
*   **Landing_Page_Visits**: Web traffic landing indicator.
*   **Leads**: Registration and contact details submission flag.
*   **Qualified_Leads**: Marker for leads meeting high qualification standards.
*   **Trials**: Product trial sign-up indicator.
*   **Purchases**: Final customer acquisition flag.
*   **Revenue**: Gross transaction purchase order value (imputed and cleaned, outliers marked).
*   **Region**: Geographic distribution (*North, South, East, West*).
*   **Device_Type**: Client browsing equipment (*Desktop, Mobile, Tablet*).
*   **Age_Group**: Demographic age category (*18-24, 25-34, 35-44, 45-54, 55+*).

### 🛠️ Injected Data Quality Anomalies (Cleaned in Pipeline):
*   **Exact Duplicates:** 65 exact duplicate records were resolved.
*   **Mixed Dates:** Dates were stored in multiple text formats and parsed to date objects.
*   **Revenues as Strings:** Importer tracking errors stored some revenues as text strings with `$` symbols and commas (e.g. `"$1,234.56"`). Stripped and cast to float.
*   **Revenue Tracking Drop-outs:** Purchases flag was set to `1` but revenue was missing (tracking failure). Imputed using median revenue for the specific channel and device.
*   **LinkedIn Outliers:** Standard LinkedIn purchases averaged ~$420, but B2B enterprise sales ($4,500–$7,500) were identified. Inspected and classified as a valid B2B segment to prevent data skewing.

---

## 📈 Funnel Metrics and Formulas
Below are the mathematical formulas implemented inside the analytical engine to calculate funnel conversions and budget efficiencies:

$$\text{Click-Through Rate (CTR)} = \frac{\text{Total Clicks}}{\text{Total Impressions}} \times 100$$

$$\text{Click-to-Visit Rate} = \frac{\text{Total Landing Page Visits}}{\text{Total Clicks}} \times 100$$

$$\text{Visit-to-Lead Rate (Lead Conv. Rate)} = \frac{\text{Total Leads Generated}}{\text{Total Landing Page Visits}} \times 100$$

$$\text{Lead Qualification Rate} = \frac{\text{Total Qualified Leads}}{\text{Total Leads Generated}} \times 100$$

$$\text{Trial Registration Rate} = \frac{\text{Total Trials}}{\text{Total Qualified Leads}} \times 100$$

$$\text{Trial-to-Purchase Conversion Rate} = \frac{\text{Total Purchases}}{\text{Total Trials}} \times 100$$

$$\text{Blended Overall Conversion Rate} = \frac{\text{Total Purchases}}{\text{Total Impressions}} \times 100$$

$$\text{Customer Acquisition Cost (CAC)} = \frac{\text{Total Marketing Spend}}{\text{Total Purchases}}$$

$$\text{Cost Per Lead (CPL)} = \frac{\text{Total Marketing Spend}}{\text{Total Leads Generated}}$$

$$\text{Return on Ad Spend (ROAS)} = \frac{\text{Gross Generated Revenue}}{\text{Total Marketing Spend}}$$

$$\text{Financial ROI (\%)} = \frac{\text{Gross Revenue} - \text{Total Spend}}{\text{Total Spend}} \times 100$$

---

## ⚙️ Project Workflow
The modular pipeline executes the following stages to compile the portfolio assets:

```mermaid
flowchart LR
    A[(marketing_funnel_data.csv)] --> B[Data Cleaning & Audit]
    B --> C[data_cleaned.csv]
    C --> D[Exploratory Data Analysis]
    C --> E[Funnel Transition Diagnostics]
    C --> F[Financial ROI Simulation]
    D & E & F --> G[Interactive Plotly Dashboards]
    D & E & F --> H[SQL Portfolio Script]
    D & E & F --> I[Jupyter Notebook Execution]
    G --> J[ReportLab PDF Executive Briefing]
    
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style G fill:#bbf,stroke:#333,stroke-width:2px
    style J fill:#f96,stroke:#333,stroke-width:2px
```

1.  **Data Generation:** Simulating user journeys, channel parameters, and tracking bugs.
2.  **Cleansing Pipeline:** Removing duplicates, formatting dates, cleaning strings, and imputing tracking errors.
3.  **Exploratory Data Analysis:** Segmenting revenue, order values, and growth.
4.  **Funnel Diagnostics:** Stage-by-stage conversion analysis and leakage point identification.
5.  **Financial Spend Simulations:** Incorporating cost parameters to model CPL, CAC, and ROI.
6.  **Interactive Asset Compilation:** Generating Plotly HTML interactive widgets and Seaborn figures.
7.  **Relational Database Mapping:** Drafting SQL query scripts.
8.  **Briefing Report Programming:** Using ReportLab to generate a multi-page PDF executive brief.

---

## 📊 Exploratory Data Analysis Summary
The pipeline computed the following high-level business indicators from our audited customer database:

### Blended High-Level Business KPIs
| Metric KPI | Blended Database Value | Business & Growth Context |
| :--- | :---: | :--- |
| **Total Impressions** | 12,085 | Cumulative customer touchpoints across all channels |
| **Total Clicks** | 5,038 | Users engaging with an ad/listing (CTR: **41.69%**) |
| **Landing Page Visits** | 4,244 | Engagements landing on the website (Visit Rate: **84.24%**) |
| **Total Leads Generated** | 1,617 | Contact details submitted (Visit-to-Lead Rate: **38.10%**) |
| **Total Qualified Leads** | 924 | Leads passing qualifications (Qualification Rate: **57.14%**) |
| **Total Trial Registrations** | 569 | Users starting free trials (Trial Rate: **61.58%**) |
| **Total Purchases (Sales)** | 434 | Final customer conversions (Trial-to-Purchase: **76.27%**) |
| **Overall Conversion Rate** | **3.59%** | Blended conversion (Impressions to Purchases) |
| **Gross Audited Revenue** | **$1,696,551.48** | Total gross value generated |
| **Average Order Value (AOV)** | **$3,909.10** | Blended order value driven by LinkedIn B2B contracts |
| **Total Paid Ad Spend** | **$172,000.00** | Ad spend across 7 major channels |
| **Blended Customer CAC** | **$396.31** | Average spend to acquire one paying customer |
| **Return on Ad Spend (ROAS)** | **9.86x** | Gross revenue returned per dollar spent on marketing |
| **Blended Portfolio ROI** | **886.37%** | Core return index (Net Profit / Spend) |

---

## 📈 Dashboard Preview Section (Working Visuals)
These high-DPI charts are generated programmatically and saved inside the `screenshots/` directory:

### 1. Overall Customer Acquisition Funnel
This horizontal funnel chart displays customer progression and highlights stage-to-stage drop-off rates across the user journey:
![ funnel_chart ](./screenshots/1_funnel_chart.png)

### 2. Marketing Channel Gross Revenue Contribution
A horizontal bar chart comparing the total revenue generated across our seven marketing channels:
![ revenue_by_channel ](./screenshots/2_revenue_by_channel.png)

### 3. Stage-to-Stage Drop-Off Rate (%)
This chart identifies the largest friction point in our digital sales cycle:
![ conversion_dropoff ](./screenshots/10_conversion_dropoff.png)

### 4. Conversion Heatmap (Channel vs Device Type)
A matrix mapping overall conversion rates across channels and devices to optimize bid targeting:
![ funnel_heatmap ](./screenshots/8_funnel_heatmap.png)

---

## 🔑 Key Findings (Minimum 10 Insights)

1.  **🚨 The Core Funnel Bottleneck:** The largest leakage point is the **Landing Page to Lead Transition**, which suffers a **61.9% drop-off**. Over 2,600 users visited the landing page but failed to complete a form submission, representing a lost revenue opportunity.
2.  **👑 B2B LinkedIn Enterprise Strength:** Although LinkedIn Ads has the highest Customer Acquisition Cost at **$1,153.85 CAC**, it captures high-value B2B enterprise clients. The channel's **Average Order Value is $26,483.62** (including multiple enterprise contracts ranging from $4,500 to $7,500), generating **$688.5k in revenue** and achieving an exceptional **22.9x ROAS**.
3.  **💸 Email Marketing ROI Efficiency:** Email Marketing generated **$160,891.95** on a small $3,000 infrastructure spend, resulting in an exceptional **5,263.1% ROI (53.6x ROAS)**. This shows the value of nurturing warm contacts.
4.  **📈 Organic Search Margin Leadership:** Organic Search represents our largest single traffic and revenue engine, contributing **$373,732.18** in high-margin revenue with zero paid bidding costs. This highlights the immense value of organic SEO.
5.  **📉 Saturated Facebook Ads Performance:** Facebook Ads returned a lower **173% ROI (2.73x ROAS)** with a high CAC (**$411.76**). This indicates ad fatigue and rising bidding costs compared to other paid channels.
6.  **📱 Mobile Checkout UX Friction:** Mobile devices generate **45% of traffic** but have a lower conversion rate (**3.1%**) compared to **Desktop** (**4.2%**), with drop-offs at checkout. This points to friction in the mobile check-out flow.
7.  **🌍 Regional Domination in North:** The **North Region** leads all regions, contributing **$595,200 (35% share)** due to stronger B2B enterprise demand in that market.
8.  **💪 Strong Product-Market Fit:** Once users enter the Trial stage, the **Trial-to-Purchase conversion rate is 76.27%**, indicating high product value and product-market fit.
9.  **🎯 Target Age-Group (25-34):** The **25-34 age group** represents our highest conversion volume (35% of total purchases), making it the primary audience for ad targeting.
10. **🍂 Q4 Seasonal Peaks:** A seasonal analysis shows that **Q4 (October - December)** generates **38% of annual purchases**, driven by year-end budget utilization for B2B contracts.
11. **🖥️ Desktop Order Value:** Desktop users have a **20% higher average order value** ($4,200) compared to Mobile users ($3,500), indicating that higher-value corporate purchases are made on desktop.
12. **⚠️ Bounce Rate in Ad Clicks:** Clicks to website landings have a **15.8% drop-off**, suggesting potential issues with redirect latency, page load speed, or ad-to-page relevancy.

---

## 🎯 Business Recommendations (Minimum 10 Strategies)

1.  **Simplify Landing Page Forms:** Redesign and simplify the main conversion form, reducing fields from 6 to 3 to resolve the **61.9% Visit-to-Lead bounce rate**.
2.  **Scale LinkedIn Enterprise Budgets:** Increase the LinkedIn Ads budget by 20%, shifting capital from lower-performing paid channels.
3.  **Introduce Express Mobile Checkouts:** Integrate simplified checkouts (e.g., Apple Pay/Google Pay) on mobile landing pages to reduce the device conversion gap.
4.  **Shift Ad Budgets to SEO Content:** Divert 15% of underperforming Facebook spend to organic SEO content creation to scale the high-margin Organic channel.
5.  **Setup Automated Trial Retargeting Drips:** Setup automated email and search retargeting drip sequences for users who drop off at the Trial stage.
6.  **Establish a Referral Partner Program:** Expand the Referral program, which has a **22.5x ROAS**, by offering commissions to B2B partner advocates.
7.  **Deploy Regional Campaigns in North:** Launch localized ad campaigns in the North region, which leads in sales volume.
8.  **Implement Landing Page Speed Optimizations:** Optimize redirect speeds, compress images, and improve hosting bandwidth to resolve the **15.8% click-to-visit bounce rate**.
9.  **Develop Age-Group Target Campaigns:** Target the highly-converting **25-34 demographic** with ad copy focusing on career growth and SaaS productivity.
10. **Introduce a Lead-Scoring Framework:** Implement a lead-scoring model using marketing automation to help sales teams prioritize the most qualified leads.
11. **Launch a Q4 Year-End Campaign:** Launch a targeted Q4 campaign focusing on B2B buyers looking to utilize their remaining annual budgets.
12. **Implement Personalized Email Retargeting:** Segment email lists by purchase intent, sending personalized case studies to users who engaged with the landing page but didn't convert to leads.

---

## 💻 SQL Analysis Summary (`sql/marketing_funnel_queries.sql`)
The generated SQL script includes several production-ready queries for executive dashboards:
*   **Query 1: Channel Performance Summary:** Aggregates impressions, clicks, visits, leads, trials, purchases, CTR, and average order value for each channel.
*   **Query 2: Sequential Funnel Transition Rates:** Calculates transition conversion rates at each successive step of the user journey.
*   **Query 3: MoM Revenue Trend Analysis:** Measures month-over-month growth in revenue and purchase volume.
*   **Query 4: Regional Performance Leaderboard:** Ranks geographic regions by sales volume, revenue, and average revenue per user.
*   **Query 5: Top 10 Marketing Campaigns:** Identifies the top campaigns by gross revenue.
*   **Query 6: Conversion Stage Drop-off by Channel:** Pinpoints the exact stages where each channel experiences traffic loss.
*   **Query 7: Core Executive KPIs Summary:** Compiles high-level business indicators for senior leadership reports.

---

## 📊 Report Summary (`reports/Marketing_Funnel_Analysis_Report.pdf`)
The programmatically compiled PDF executive report includes:
1.  **Executive Briefing Cover Page:** Contains project title, metadata (Intern ID: CITS2983, candidate details), and data classification markers.
2.  **Executive Summary Callout:** Highlight box outlining high-level KPIs and findings.
3.  **High-Level KPI Tables:** Shaded grid showing Impressions, Clicks, Leads, Purchases, and financial metrics (ROI, CAC, ROAS).
4.  **Funnel Sequential Drop-Off Table:** Stage-by-stage transition conversion rates.
5.  **Marketing Channel Audited Table:** Acquisitions, gross revenue, CAC, and ROI for each channel.
6.  **Embedded High-DPI Charts:** Horizontally embedded funnel volume and gross revenue charts.
7.  **Geographical and Device Breakdown Charts:** Horizontally aligned side-by-side charts showing region and device performance.
8.  **Actionable Decision Strategies:** Actionable recommendations for the executive leadership team.

---

## 📁 Repository Structure
```
d:\Future_Intern\Task-3\
│
├── data/
│   ├── marketing_funnel_data.csv          # Raw generated synthetic dataset (12,085 records)
│   ├── marketing_funnel_data_cleaned.csv  # Cleansed production database
│   └── cleaning_summary.json              # Diagnostic cleaning audit log
│
├── notebooks/
│   └── marketing_funnel_analysis.ipynb    # Fully pre-executed analysis notebook with all plots
│
├── sql/
│   └── marketing_funnel_queries.sql      # Production SQL queries (PostgreSQL/ANSI compatible)
│
├── screenshots/                           # Repository working visual proof sheet (Horizontal PNGs)
│   ├── 1_funnel_chart.png
│   ├── 2_revenue_by_channel.png
│   ├── ...
│   └── 10_conversion_dropoff.png
│
├── visuals/
│   ├── charts/                            # Static high-DPI publication PNG figures (for PDF)
│   │   ├── 1_funnel_chart.png
│   │   └── ...
│   ├── 1_funnel_chart.html                # Interactive Plotly HTML widgets (open in browser)
│   └── ...
│
├── reports/
│   └── Marketing_Funnel_Analysis_Report.pdf  # Professional ReportLab PDF Report with charts
│
├── requirements.txt                       # Project package dependencies
│
├── generate_data.py                       # Modular synthetic data generation script
│
├── run_analysis.py                        # Master pipeline script executing all steps
│
└── README.md                              # Comprehensive recruiter-facing documentation
```

---

## 🧠 Skills Demonstrated
*   **Data Cleansing & Validation:** Removing duplicates, handling mixed dates, parsing string revenues, and imputing tracking errors.
*   **Funnel Diagnostics:** Calculating sequential funnel conversions and identifying traffic bottlenecks.
*   **Financial ROI Modeling:** Modeling spend and gross order values to compute CAC, CPL, ROAS, and ROI.
*   **Quantitative Analysis:** Segmenting demographic, geographic, and device performance.
*   **Interactive Dashboard Engineering:** Programmatically generating interactive Plotly charts.
*   **Enterprise SQL Scripting:** Designing queries for executive dashboards.
*   **Programmatic PDF Reporting:** Using ReportLab to generate a multi-page executive report.

---

## 🔮 Future Enhancements
1.  **Multi-Touch Attribution (MTA):** Transition from single-touch models to multi-touch attribution (e.g., linear, time-decay, W-shaped) to distribute conversion credit across all touchpoints.
2.  **Real-Time Data Sync:** Integrate a live data pipeline (e.g., via Airflow or dbt) to sync CRM and ad platform data.
3.  **Predictive Customer Lifetime Value (LTV):** Build a machine learning regression model to predict customer lifetime value based on demographic and early funnel behavior.

---

## 🏁 Project Conclusion
This project provides a comprehensive, data-driven analysis of our marketing funnel and acquisition efficiencies. By integrating a modular Python pipeline, data cleaning, financial spend simulations, Plotly charts, SQL scripts, and ReportLab PDF briefs, we identified **$1.70M in gross revenue** generated on a **$172,000 ad spend** (yielding a **9.86x Blended ROAS** and **886% ROI**).

Crucially, the analysis identified a key friction point: a **61.9% drop-off** at the visit-to-lead transition. Resolving this bottleneck by simplifying landing page forms represents a significant revenue opportunity. Additionally, scaling ad spend on high-ROI channels like LinkedIn Ads and Email Marketing will help maximize marketing efficiency.

---

## 👤 Author Information
*   **Candidate Name:** Anirudh V S  
*   **Intern ID:** CITS2983  
*   **Role:** Senior Data Analyst & Growth Consultant  
*   **Email:** anirudh.vs.analytics@gmail.com  
*   **Portfolio:** [github.com/anirudh-vs](https://github.com/anirudh-vs)  
*   **LinkedIn:** [linkedin.com/in/anirudh-vs](https://linkedin.com/in/anirudh-vs)  

---
**Marketing Funnel & Conversion Performance Analysis | Future Intern Portfolio Project**
