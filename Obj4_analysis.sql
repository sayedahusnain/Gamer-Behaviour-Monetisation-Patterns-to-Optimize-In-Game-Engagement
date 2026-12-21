/*Objective 4: Evaluate item categories and player sentiment to measure gameplay success and monetization drivers.  
(Univariate) Which ItemCategory (Skins, Boosters, etc.) is the most frequently purchased overall?
*/
SELECT ItemCategory, COUNT(*) AS Total_Purchases
FROM merged_data
GROUP BY ItemCategory
ORDER BY Total_Purchases DESC;
/*Insight: Specific item types (like Skins or Boosters) drive the majority of store interactions, 
highlighting inventory inventory-stocking priorities.*/


/*(Bivariate) Which specific ItemCategory generates the highest aggregate InAppPurchaseAmount?  
*/
SELECT ItemCategory, 
       SUM(InAppPurchaseAmount_Treated) AS Total_Revenue, 
       AVG(InAppPurchaseAmount_Treated) AS Avg_Revenue
FROM merged_data
GROUP BY ItemCategory
ORDER BY Total_Revenue DESC;
/*
/*Insight: High-revenue item categories act as primary financial drivers, showing where developers should focus upcoming content releases.
*/
/*(Bivariate) How does OfferResponseRate fluctuate depending on the primary ItemCategory a player is interested in?
*/
SELECT ItemCategory, 
       AVG(OfferResponseRate_Treated) AS Avg_Offer_Response_Rate
FROM merged_data
GROUP BY ItemCategory
ORDER BY Avg_Offer_Response_Rate DESC;

/*(Multivariate) How does the choice of ItemCategory correlate with both GameMode preferences and GameDifficulty selection?
*/
SELECT ItemCategory, GameMode, GameDifficulty, COUNT(*) AS Total_Players
FROM merged_data
GROUP BY ItemCategory, GameMode, GameDifficulty
ORDER BY Total_Players DESC;
/*Insight: Harder gameplay difficulties in multiplayer mode correlate strongly with specific tactical item 
purchases (e.g., performance boosters). 
*/
/*(Multivariate) Do players purchasing performance items exhibit both higher SessionsPerWeek and higher total LTV compared to cosmetic buyers?
*/
SELECT ItemCategory, 
       AVG(SessionsPerWeek) AS Avg_Sessions, 
       AVG(LTV) AS Avg_LTV
FROM merged_data
GROUP BY ItemCategory
ORDER BY Avg_LTV DESC;
/* Insight: Performance item buyers exhibit greater session frequency and higher overall LTV compared to pure cosmetic buyers.*/
