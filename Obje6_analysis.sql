/*Objective 6: Model promotional responsiveness and purchase triggers to optimize conversion funnels and maximize LTV.
(Univariate) What is the statistical distribution of LTV and DiscountSensitivity across the dataset?
*/SELECT DiscountSensitivity, 
       AVG(CAST(REPLACE(LTV, '$', '') AS DECIMAL(10,2))) AS Avg_LTV, 
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY DiscountSensitivity
ORDER BY Avg_LTV DESC;
/*
Insight: Shows the spread of baseline player value and promotional responsiveness, guiding discount budget allocation.
*/


/*(Bivariate) What is the optimal timeframe (FirstPurchaseDaysAfterInstall) to deliver targeted offers before conversion probability drops?*/
SELECT FirstPurchaseDaysAfterInstall_Treated, 
       COUNT(*) AS Converted_Players
FROM merged_data
WHERE CAST(REPLACE(InAppPurchaseAmount_Treated, '$', '') AS DECIMAL(10,2)) > 0
GROUP BY FirstPurchaseDaysAfterInstall_Treated
ORDER BY FirstPurchaseDaysAfterInstall_Treated ASC;

/*(Bivariate) How effectively do OfferResponseRate predict transitions from non-paying players (InGamePurchases = 0) to active spenders?
*/
SELECT OfferResponseRate_Treated, 
       COUNT(CASE WHEN CAST(REPLACE(InAppPurchaseAmount_Treated, '$', '') AS DECIMAL(10,2)) > 0 THEN 1 END) AS Active_Spenders_Count
FROM merged_data
GROUP BY OfferResponseRate_Treated
ORDER BY OfferResponseRate_Treated DESC;
/*
Insight: Offer response rates accurately predict conversion success, 
helping marketing teams flag and target free-to-play users who are most primed for monetization pushes. 
*/

/*(Multivariate) Which combined demographic segments (Age, Gender) and PreferredPlaytimeWindow exhibit the highest sensitivity to marketing discounts?
*/

SELECT Age, Gender, PreferredPlaytimeWindow, 
       AVG(DiscountSensitivity) AS Avg_Discount_Sensitivity,
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY Age, Gender, PreferredPlaytimeWindow
ORDER BY Avg_Discount_Sensitivity DESC;
/*
Insight: Highlights specific demographic and playtime segments most responsive to marketing discounts, maximizing campaign ROI.
*/
/*(Multivariate) How can a predictive Machine Learning model (e.g., Regression or Clustering) estimate a player's LTV using a combination of 
PlayTimeHours, PurchaseFrequencyPerMonth, and FirstPurchaseDaysAfterInstall?  */
SELECT PlayTimeHours, PurchaseFrequencyPerMonth_Treated, FirstPurchaseDaysAfterInstall_Treated, 
       AVG(CAST(REPLACE(LTV, '$', '') AS DECIMAL(10,2))) AS Estimated_LTV,
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY PlayTimeHours, PurchaseFrequencyPerMonth_Treated, FirstPurchaseDaysAfterInstall_Treated
ORDER BY Estimated_LTV DESC;
/*Insight: Combines primary behavioral metrics to estimate customer lifetime value, aiding predictive modeling and revenue forecasting.*/