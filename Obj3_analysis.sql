/*Objective 3: Analyze spending behavior, engagement levels, and retention to uncover drivers of churn and loyalty.  
(Univariate) What is the distribution of player retention when measured by MonthsActive?*/
select MonthsActive_Treated from player_monetisation;
alter table player_monetisation
rename  column `MonthsActive-Traeted` to MonthsActive_Treated ;
SELECT MonthsActive_Treated, COUNT(*) AS Total_Players
FROM player_monetisation
GROUP BY MonthsActive_Treated
ORDER BY MonthsActive_Treated DESC;
/*Insight / Interpretation: Insight: The distribution of active months reveals the typical player lifecycle and helps identify the critical drop-off periods where users stop playing, guiding targeted retention campaigns.*/


/*(Bivariate) What is the direct relationship between a player's EngagementLevel (Low, Medium, High) and their overall SpendingSegment?*/
SELECT EngagementLevel, SpendingSegment, COUNT(*) AS Total_Players
FROM merged_data
GROUP BY EngagementLevel, SpendingSegment
ORDER BY Total_Players DESC;
/*Insight / Interpretation: Insight: Highly engaged players strongly correlate with premium spending segments (like Whales and Dolphins), 
proving that maintaining high user engagement directly drives in-game monetization and revenue. */


/*(Bivariate) How does initial conversion speed (FirstPurchaseDaysAfterInstall) influence long-term PurchaseFrequencyPerMonth?*/
SELECT FirstPurchaseDaysAfterInstall_Treated, 
       AVG(PurchaseFrequencyPerMonth_Treated) AS Avg_Purchase_Frequency, 
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY FirstPurchaseDaysAfterInstall_Treated
ORDER BY FirstPurchaseDaysAfterInstall_Treated ASC;
/*Insight / Interpretation: Insight: Players who make their first purchase sooner after installation tend to exhibit higher 
long-term monthly purchase frequencies, indicating that early monetization funnels are crucial for long-term customer value. */

/*(Multivariate) What is the correlation between MonthsActive, SessionsPerWeek, and total LTV to distinguish loyal players from churn risks?  */
SELECT MonthsActive_Treated, SessionsPerWeek, 
       AVG(LTV) AS Avg_LTV, 
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY MonthsActive_Treated, SessionsPerWeek
ORDER BY Avg_LTV DESC;	
/*Insight: Combining high tenure with frequent weekly sessions successfully distinguishes ultra-loyal high-LTV players from early 
churn risks.*/

/*(Multivariate) Can players at risk of disengagement be classified by analyzing the interaction between a drop in 
EngagementLevel, high DiscountSensitivity, and low OfferResponseRate?
*/
SELECT EngagementLevel, DiscountSensitivity, OfferResponseRate_Treated, 
       COUNT(*) AS Total_Players
FROM merged_data
GROUP BY EngagementLevel, DiscountSensitivity, OfferResponseRate_Treated
ORDER BY Total_Players DESC;

/*Insight: Players showing dropping engagement combined with high discount sensitivity act as primary indicators for 
targeted retention interventions. */