use player_analytics;

/*Objective 2: Understand player behavior across demographics, regions, and spending segments to personalize experiences.
(Univariate) What is the baseline demographic breakdown (Age, Gender, Location) of the entire player base?*/
SELECT Gender, 
       AVG(PlayTimeHours) AS Avg_PlayTime_Hours, 
       SUM(PlayTimeHours) AS Total_PlayTime_Hours, 
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY Gender
ORDER BY Avg_PlayTime_Hours DESC;
/*Insight: Total and average playtimes show balanced or specific demographic leanings, 
helping tailor targeted marketing and community events. */


/*(Bivariate) How do engagement metrics like total PlayTimeHours differ specifically between Gender groups?*/
SELECT Location, PaymentMethod, COUNT(*) AS Transaction_Count
FROM player_monetization
GROUP BY Location, PaymentMethod
ORDER BY Location, Transaction_Count DESC;
/*Insight / Interpretation: Insight: Different regions show distinct preferences for specific payment gateways ]
(e.g., Credit Cards vs. Digital Wallets), enabling localized checkout optimization to reduce drop-offs.*/

/*(Bivariate) Which PaymentMethod dominates specific geographic Location cohorts?*/
SELECT Location, PaymentMethod, COUNT(*) AS Transaction_Count
FROM player_monetisation
GROUP BY Location, PaymentMethod
ORDER BY Location, Transaction_Count DESC;
/* Insight / Interpretation: Insight: Different regions show distinct preferences for specific payment gateways 
(e.g., Credit Cards vs. Digital Wallets), enabling localized checkout optimization to reduce drop-offs.*/


/*(Multivariate) How do monetization tiers (SpendingSegment: Minnow, Dolphin, Whale) distribute across different GameGenre preferences and Age groups?
*/
SELECT GameGenre, SpendingSegment, Age, COUNT(*) AS Total_Players
FROM merged_data
GROUP BY GameGenre, SpendingSegment, Age
ORDER BY Total_Players DESC;

/*Insight / Interpretation: Insight: High-value spenders (Whales) cluster in specific genre preferences and age groups, 
allowing the marketing team to design targeted promotional campaigns and VIP offerings for those specific demographics. */


/*(Multivariate) Does the average PlayerLevel attained by players vary significantly when segmenting by 
both Age demographic and geographic Location?
*/
SELECT Age, Location, 
       AVG(PlayerLevel) AS Avg_Player_Level, 
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY Age, Location
ORDER BY Avg_Player_Level DESC;

/* Insight / Interpretation: Insight: Progression milestones (PlayerLevel) vary across different geographic regions and age groups, 
helping developers identify which regional cohorts face progression bottlenecks or require localized difficulty adjustments.*/