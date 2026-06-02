-- ==============================================================================
-- MARKETING FUNNEL & CONVERSION PERFORMANCE ANALYSIS QUERY PORTFOLIO
-- Senior Data Analyst & Analytics Consultant | Internship Project Portfolio
-- Database Dialect: PostgreSQL / Standard ANSI SQL
-- ==============================================================================

-- 1. CHANNEL PERFORMANCE SUMMARY
-- Business Question: Which marketing channels are driving the highest volume, conversions, and revenue?
SELECT 
    Marketing_Channel,
    COUNT(User_ID) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    SUM(Landing_Page_Visits) AS Total_Visits,
    SUM(Leads) AS Total_Leads,
    SUM(Qualified_Leads) AS Total_Qualified_Leads,
    SUM(Trials) AS Total_Trials,
    SUM(Purchases) AS Total_Purchases,
    SUM(Revenue) AS Total_Revenue,
    
    -- Conversion Rates (Calculated safely to avoid divide-by-zero errors)
    ROUND(CAST(SUM(Clicks) AS NUMERIC) / NULLIF(COUNT(User_ID), 0) * 100, 2) AS CTR_Percentage,
    ROUND(CAST(SUM(Landing_Page_Visits) AS NUMERIC) / NULLIF(SUM(Clicks), 0) * 100, 2) AS Click_to_Visit_Percentage,
    ROUND(CAST(SUM(Leads) AS NUMERIC) / NULLIF(SUM(Landing_Page_Visits), 0) * 100, 2) AS Visit_to_Lead_Percentage,
    ROUND(CAST(SUM(Purchases) AS NUMERIC) / NULLIF(COUNT(User_ID), 0) * 100, 2) AS Overall_Conversion_Percentage,
    
    -- Average Order Value
    ROUND(CAST(SUM(Revenue) AS NUMERIC) / NULLIF(SUM(Purchases), 0), 2) AS Average_Order_Value
FROM 
    marketing_funnel_data
GROUP BY 
    Marketing_Channel
ORDER BY 
    Total_Revenue DESC;


-- 2. SEQUENTIAL FUNNEL CONVERSION RATES
-- Business Question: What are the transition conversion rates at each successive step of the user journey?
WITH FunnelVolumes AS (
    SELECT 
        SUM(Impressions) AS impressions,
        SUM(Clicks) AS clicks,
        SUM(Landing_Page_Visits) AS visits,
        SUM(Leads) AS leads,
        SUM(Qualified_Leads) AS qual_leads,
        SUM(Trials) AS trials,
        SUM(Purchases) AS purchases
    FROM 
        marketing_funnel_data
)
SELECT
    impressions AS Impressions_Volume,
    
    clicks AS Clicks_Volume,
    ROUND(CAST(clicks AS NUMERIC) / NULLIF(impressions, 0) * 100, 2) AS Impression_to_Click_Rate,
    
    visits AS Visits_Volume,
    ROUND(CAST(visits AS NUMERIC) / NULLIF(clicks, 0) * 100, 2) AS Click_to_Visit_Rate,
    
    leads AS Leads_Volume,
    ROUND(CAST(leads AS NUMERIC) / NULLIF(visits, 0) * 100, 2) AS Visit_to_Lead_Rate,
    
    qual_leads AS Qualified_Leads_Volume,
    ROUND(CAST(qual_leads AS NUMERIC) / NULLIF(leads, 0) * 100, 2) AS Lead_to_Qual_Rate,
    
    trials AS Trials_Volume,
    ROUND(CAST(trials AS NUMERIC) / NULLIF(qual_leads, 0) * 100, 2) AS Qual_to_Trial_Rate,
    
    purchases AS Purchases_Volume,
    ROUND(CAST(purchases AS NUMERIC) / NULLIF(trials, 0) * 100, 2) AS Trial_to_Purchase_Rate,
    
    ROUND(CAST(purchases AS NUMERIC) / NULLIF(impressions, 0) * 100, 2) AS Blended_End_to_End_Conv_Rate
FROM 
    FunnelVolumes;


-- 3. REVENUE TREND ANALYSIS OVER TIME (MONTHLY)
-- Business Question: What is the month-over-month growth trend in revenue and purchases?
SELECT 
    DATE_TRUNC('month', CAST(Date AS DATE)) AS Calendar_Month,
    COUNT(CASE WHEN Purchases = 1 THEN 1 END) AS Sales_Volume,
    SUM(Revenue) AS Monthly_Revenue,
    ROUND(AVG(Revenue), 2) AS Avg_Purchase_Value,
    -- Month-over-Month growth (requires lag function)
    ROUND(
        (SUM(Revenue) - LAG(SUM(Revenue), 1) OVER (ORDER BY DATE_TRUNC('month', CAST(Date AS DATE)))) 
        / LAG(SUM(Revenue), 1) OVER (ORDER BY DATE_TRUNC('month', CAST(Date AS DATE))) * 100, 
        2
    ) AS MoM_Growth_Percentage
FROM 
    marketing_funnel_data
GROUP BY 
    Calendar_Month
ORDER BY 
    Calendar_Month;


-- 4. REGIONAL PERFORMANCE LEADERBOARD
-- Business Question: Which regions drive the highest revenue and best conversion rates?
SELECT 
    Region,
    COUNT(User_ID) AS Total_Users,
    SUM(Purchases) AS Acquisitions,
    SUM(Revenue) AS Revenue,
    ROUND(CAST(SUM(Purchases) AS NUMERIC) / NULLIF(COUNT(User_ID), 0) * 100, 2) AS Region_Conversion_Rate,
    ROUND(SUM(Revenue) / NULLIF(SUM(Purchases), 0), 2) AS Region_AOV,
    ROUND(SUM(Revenue) / NULLIF(COUNT(User_ID), 0), 2) AS Revenue_Per_User
FROM 
    marketing_funnel_data
GROUP BY 
    Region
ORDER BY 
    Revenue DESC;


-- 5. TOP 10 CAMPAIGNS BY REVENUE & ROAS PERFORMANCE
-- Business Question: Which marketing campaigns are most successful at driving high-value transactions?
SELECT 
    Campaign_Name,
    Marketing_Channel,
    COUNT(User_ID) AS Campaign_Impressions,
    SUM(Purchases) AS Campaign_Acquisitions,
    SUM(Revenue) AS Campaign_Revenue,
    ROUND(CAST(SUM(Purchases) AS NUMERIC) / NULLIF(COUNT(User_ID), 0) * 100, 2) AS Campaign_Conversion_Rate,
    ROUND(SUM(Revenue) / NULLIF(SUM(Purchases), 0), 2) AS Campaign_AOV
FROM 
    marketing_funnel_data
GROUP BY 
    Campaign_Name, 
    Marketing_Channel
ORDER BY 
    Campaign_Revenue DESC
LIMIT 10;


-- 6. CONVERSION STAGE DROP-OFF ANALYSIS BY CHANNEL
-- Business Question: Where are we losing the most traffic for each channel? Identifying custom funnel bottlenecks.
SELECT 
    Marketing_Channel,
    SUM(Impressions) AS Impressions,
    SUM(Clicks) AS Clicks,
    -- Drop off at click stage
    ROUND((1 - (CAST(SUM(Clicks) AS NUMERIC) / NULLIF(SUM(Impressions), 0))) * 100, 2) AS Click_Dropoff_Pct,
    SUM(Landing_Page_Visits) AS Visits,
    -- Drop off at visit stage
    ROUND((1 - (CAST(SUM(Landing_Page_Visits) AS NUMERIC) / NULLIF(SUM(Clicks), 0))) * 100, 2) AS Visit_Dropoff_Pct,
    SUM(Leads) AS Leads,
    -- Drop off at lead stage
    ROUND((1 - (CAST(SUM(Leads) AS NUMERIC) / NULLIF(SUM(Landing_Page_Visits), 0))) * 100, 2) AS Lead_Dropoff_Pct,
    SUM(Purchases) AS Purchases,
    -- Drop off at final purchase stage (Visits to Purchase drop-off)
    ROUND((1 - (CAST(SUM(Purchases) AS NUMERIC) / NULLIF(SUM(Landing_Page_Visits), 0))) * 100, 2) AS Visit_to_Purchase_Dropoff_Pct
FROM 
    marketing_funnel_data
GROUP BY 
    Marketing_Channel
ORDER BY 
    Impressions DESC;


-- 7. CORE BUSINESS KPI OVERVIEW METRICS
-- Business Question: What are the high-level metrics for senior management reports?
SELECT 
    COUNT(DISTINCT User_ID) AS Unique_Users_Audited,
    SUM(Impressions) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    SUM(Leads) AS Total_Leads,
    SUM(Purchases) AS Customer_Acquisitions,
    SUM(Revenue) AS Cumulative_Revenue,
    ROUND(SUM(Revenue) / NULLIF(SUM(Purchases), 0), 2) AS Overall_Average_Order_Value,
    ROUND(CAST(SUM(Purchases) AS NUMERIC) / NULLIF(SUM(Impressions), 0) * 100, 2) AS Overall_Funnel_Conversion_Rate
FROM 
    marketing_funnel_data;
