import os
import numpy as np
import pandas as pd
import random
from datetime import datetime, timedelta

def generate_synthetic_data(num_records=12000, seed=42):
    np.random.seed(seed)
    random.seed(seed)
    
    # Define categories
    channels = [
        "Google Ads", "Facebook Ads", "Instagram Ads", 
        "LinkedIn Ads", "Organic Search", "Email Marketing", "Referral"
    ]
    
    campaigns = {
        "Google Ads": ["GOOG_Search_Brand", "GOOG_Search_Generic", "GOOG_Display_Retargeting"],
        "Facebook Ads": ["FB_Prospecting_Lookalike", "FB_Retargeting_Leads", "FB_Brand_Awareness"],
        "Instagram Ads": ["IG_Influencer_Co-op", "IG_Stories_Promo", "IG_Reels_Brand"],
        "LinkedIn Ads": ["LI_Enterprise_ABM", "LI_Tech_Whitepaper", "LI_Sponsored_InMail"],
        "Organic Search": ["SEO_Blog_Optimization", "SEO_Product_Keywords", "SEO_Brand_Search"],
        "Email Marketing": ["EM_Weekly_Newsletter", "EM_Drip_Welcome_Series", "EM_Reengagement_Promo"],
        "Referral": ["REF_Partner_Program", "REF_Customer_Advocates", "REF_Affiliate_Network"]
    }
    
    regions = ["North", "South", "East", "West"]
    devices = ["Desktop", "Mobile", "Tablet"]
    age_groups = ["18-24", "25-34", "35-44", "45-54", "55+"]
    
    # High conversion profiles for synthetic rich funnel analysis
    # Structure: (CTR, Visit_Rate, Lead_Conv, Qualified_Lead_Rate, Trial_Rate, Purchase_Rate, Avg_Revenue)
    channel_profiles = {
        "Google Ads": (0.45, 0.85, 0.40, 0.60, 0.65, 0.45, 180.0),
        "Facebook Ads": (0.35, 0.80, 0.35, 0.50, 0.55, 0.35, 130.0),
        "Instagram Ads": (0.40, 0.82, 0.32, 0.48, 0.52, 0.32, 105.0),
        "LinkedIn Ads": (0.28, 0.88, 0.50, 0.70, 0.72, 0.50, 420.0),
        "Organic Search": (0.50, 0.90, 0.45, 0.62, 0.68, 0.46, 190.0),
        "Email Marketing": (0.55, 0.92, 0.55, 0.68, 0.58, 0.52, 145.0),
        "Referral": (0.42, 0.87, 0.42, 0.58, 0.60, 0.40, 135.0)
    }
    
    start_date = datetime(2025, 1, 1)
    
    data = []
    
    for i in range(num_records):
        user_id = f"USR_{10000 + i}"
        # Date generation with seasonal patterns (more records in Q4, holiday season)
        day_offset = np.random.randint(0, 365)
        # Add some seasonality weight
        if day_offset > 270: # Q4 (Oct - Dec)
            if np.random.rand() > 0.3:
                day_offset = np.random.randint(270, 365)
        record_date = start_date + timedelta(days=int(day_offset))
        
        # Select Channel and Campaign
        channel = np.random.choice(channels, p=[0.22, 0.20, 0.15, 0.10, 0.18, 0.10, 0.05])
        campaign = np.random.choice(campaigns[channel])
        
        # Demographic attributes
        region = np.random.choice(regions, p=[0.35, 0.25, 0.22, 0.18])
        device = np.random.choice(devices, p=[0.45, 0.45, 0.10])
        age_group = np.random.choice(age_groups, p=[0.15, 0.35, 0.25, 0.15, 0.10])
        
        # Get profiles
        ctr, visit_rate, lead_conv, qual_rate, trial_rate, purch_rate, avg_rev = channel_profiles[channel]
        
        # Device adjustment for conversion rates
        if device == "Mobile":
            ctr *= 1.05 if "Ads" in channel else 1.0
            purch_rate *= 0.85
            visit_rate *= 0.90
        elif device == "Tablet":
            ctr *= 0.90
            purch_rate *= 0.90
            visit_rate *= 0.92
            
        # Regional adjustment for revenue
        if region == "North":
            avg_rev *= 1.15
        elif region == "West":
            avg_rev *= 1.05
        elif region == "South":
            avg_rev *= 0.95
            
        # Funnel simulation
        impressions = 1
        
        clicks = 1 if np.random.rand() < ctr else 0
        visits = 0
        leads = 0
        qualified_leads = 0
        trials = 0
        purchases = 0
        revenue = 0.0
        
        if clicks == 1:
            visits = 1 if np.random.rand() < visit_rate else 0
            
        if visits == 1:
            leads = 1 if np.random.rand() < lead_conv else 0
            
        if leads == 1:
            qualified_leads = 1 if np.random.rand() < qual_rate else 0
            
        if qualified_leads == 1:
            trials = 1 if np.random.rand() < trial_rate else 0
            
        if trials == 1:
            purchases = 1 if np.random.rand() < purch_rate else 0
            
        if purchases == 1:
            # Revenue from log-normal distribution centered around avg_rev
            revenue = round(np.random.lognormal(np.log(avg_rev), 0.20), 2)
            
        data.append({
            "Date": record_date.strftime("%Y-%m-%d"),
            "User_ID": user_id,
            "Marketing_Channel": channel,
            "Campaign_Name": campaign,
            "Impressions": impressions,
            "Clicks": clicks,
            "Landing_Page_Visits": visits,
            "Leads": leads,
            "Qualified_Leads": qualified_leads,
            "Trials": trials,
            "Purchases": purchases,
            "Revenue": revenue,
            "Region": region,
            "Device_Type": device,
            "Age_Group": age_group
        })
        
    df = pd.DataFrame(data)
    
    # ------------------ INJECT DATA QUALITY ISSUES (for Step 2 Cleaning) ------------------
    # 1. Missing Values:
    # - Introduce ~1.5% missing in Age_Group, Region, and Device_Type
    for col in ["Age_Group", "Region", "Device_Type"]:
        null_indices = df.sample(frac=0.015, random_state=42).index
        df.loc[null_indices, col] = np.nan
        
    revenue_null_indices = df[df["Purchases"] == 1].sample(frac=0.02, random_state=42).index
    df.loc[revenue_null_indices, "Revenue"] = np.nan
    
    # 2. Duplicate Records:
    # - Add 85 duplicate rows (exact duplicates)
    duplicates = df.sample(n=85, random_state=42).copy()
    df = pd.concat([df, duplicates], ignore_index=True)
    
    # 3. Data Type Issues & String Formats:
    # - Convert 'Date' to mixed formats (some as DD-MM-YYYY, some as YYYY/MM/DD)
    date_indices = df.sample(frac=0.05, random_state=42).index
    for idx in date_indices:
        dt_obj = datetime.strptime(df.loc[idx, "Date"], "%Y-%m-%d")
        if idx % 2 == 0:
            df.loc[idx, "Date"] = dt_obj.strftime("%d-%m-%Y")
        else:
            df.loc[idx, "Date"] = dt_obj.strftime("%Y/%m/%d")
            
    # Format some revenue values as strings (e.g. "$1,234.56")
    purchased_non_null = df[(df["Purchases"] == 1) & (df["Revenue"].notna())]
    sample_size = min(120, len(purchased_non_null))
    rev_indices = purchased_non_null.sample(n=sample_size, random_state=42).index
    for idx in rev_indices:
        val = df.loc[idx, "Revenue"]
        df.loc[idx, "Revenue"] = f"${val:,.2f}"
            
    # 4. Outliers:
    # - Add some extreme revenue outliers (e.g., B2B enterprise purchases of $5000+ in LinkedIn)
    linkedin_purchases = df[(df["Marketing_Channel"] == "LinkedIn Ads") & (df["Purchases"] == 1)]
    outlier_indices = linkedin_purchases.sample(n=min(10, len(linkedin_purchases)), random_state=101).index
    for idx in outlier_indices:
        df.loc[idx, "Revenue"] = round(float(np.random.randint(4500, 7500)), 2)
        
    return df

if __name__ == "__main__":
    # Ensure data folder exists
    os.makedirs("data", exist_ok=True)
    
    # Generate and save
    df = generate_synthetic_data()
    output_path = os.path.join("data", "marketing_funnel_data.csv")
    df.to_csv(output_path, index=False)
    print(f"Data generation complete. Generated {len(df)} records. Saved to {output_path}")
