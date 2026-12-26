Gamer Behaviour & Monetisation Patterns to Optimize In-Game Engagement Analysis

Project Overview
An end-to-end data analytics project analyzing player engagement, spending behavior, and retention patterns across 43,058 unique players (PC, Console, and Mobile). The goal is to bridge the gap between gameplay activity and in-app monetization to optimize player onboarding, reduce churn, and maximize Player Lifetime Value (LTV).

Business Problem
Game studios often struggle to convert active free-to-play users into paying customers and risk offering misaligned discounts to high-value spenders ("Whales") while losing price-sensitive casual players ("Minnows"). This project uses data-backed segmentation, statistical testing, and predictive modeling to solve these challenges.

Tools & Technologies
* Data Cleaning & Initial EDA: Microsoft Excel
* Database & Querying: MySQL (`CAST`, `REPLACE`, Aggregations, Cohort Analysis)
* EDA, Statistics & Machine Learning: Python (`pandas`, `matplotlib`, `seaborn`, `scipy`, `statsmodels`, `scikit-learn`)
* Data Visualization: Power BI (Interactive Dashboards, Funnel Analysis, Slicers)

Dataset Summary
Three datasets linked via `PlayerID` (43,058 records, 30 cleaned & engineered features):
1. Engagement: Demographics, genre, difficulty, playtime, sessions, player level, achievements.
2. Monetisation: In-app purchase amount, LTV, spending segments (Minnow, Dolphin, Whale), payment methods, offer response rates.
3. Behavior Extensions: Game mode, preferred playtime windows, item categories.

Project Workflow
1. Data Cleaning & Preprocessing (Excel):
   * Handled missing values using median imputation (numerical) and mode consolidation (categorical).
   * Standardized text casing, payment categories, and date formats (`YYYY-MM-DD`).
   * Applied `1.5 × IQR` outlier capping on skewed metrics while deliberately retaining high-value purchase counts (3–19 purchases) to preserve authentic "Whale" behavior.
2. Database & SQL Analysis (MySQL):
   * Migrated cleaned data into a unified MySQL table (`merged_data`).
   * Resolved currency string formatting using `CAST` and `REPLACE` to run fast, single-pass analytical queries on conversion timing and user segments.
3. Exploratory Data Analysis (Python & Excel):
   * Analyzed 6 core business objectives covering gameplay dynamics, demographics, spending tiers, item preferences, progression, and retention.
4. Hypothesis Testing (Python):
   * Ran Chi-Square tests, Two-Sample Z-Tests, and Welch's T-Tests ($\alpha = 0.05$) to validate business assumptions.
5. Predictive Modeling (Python):
   * Engineered a composite `player_engagement_score` and built a Multiple Linear Regression pipeline with `StandardScaler`, `OneHotEncoder`, and VIF multicollinearity checks.
   * Achieved an $R^2$ of 0.9961 (RMSE: `0.9963`) on the test set for predicting Player LTV.
6. Interactive Dashboarding (Power BI):
   * Built multi-page executive dashboards with KPI cards, demographic breakdowns, conversion funnels, and cross-filtering slicers.

Key Findings & Insights
* Early Conversion Drives LTV: Players who make their first purchase within the first 7 days generate an average LTV of $29.81, a 62.3% uplift over late buyers ($18.36).
* Revenue Concentration: Whales (4.9% of players) average $58.23 LTV, Dolphins (26.8%) average $32.80, and Minnows (68.3%) average $16.79.
* Top Revenue Driver: Skins are the #1 purchased item category ($288.9K / 33.7% of total in-app revenue), followed by Coins ($234.7K).
* Demographic Neutrality: Average LTV is nearly identical across genders (Female: $23.28 vs. Male: $23.18), proving spending is driven by behavior rather than demographics.
* Statistical Validation: Rejected 4 out of 5 null hypotheses ($p < 0.05$), confirming significant links between location & genre, engagement & spending tier, offer responsiveness across segments, and early onboarding impact on LTV.

 Business Recommendations
* Front-Load Onboarding Offers: Target new players with welcome bundles within the first 7 days post-install to maximize long-term LTV.
* Segment-Specific Promotions: Offer exclusive premium packs to Whales and targeted discount bundles to Minnows to avoid cannibalizing full-price revenue.
* Regionalized Campaigns: Tailor marketing and live events by region based on local genre preferences.

 Dashboard Preview

<img width="1296" height="727" alt="image" src="https://github.com/user-attachments/assets/b310919c-12b4-4853-b3dd-8ebbf1eeabad" />
<img width="1234" height="684" alt="image" src="https://github.com/user-attachments/assets/e7012070-6f8a-4776-801a-56cd49627e1c" />

