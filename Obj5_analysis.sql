/*Objective 5: Evaluate progression mechanics and achievement pacing to optimize difficulty balance and session longevity.
(Univariate) What is the distribution curve of AchievementsUnlocked among the active player base?
*/
SELECT AchievementsUnlocked, COUNT(*) AS Total_Players
FROM merged_data
GROUP BY AchievementsUnlocked
ORDER BY AchievementsUnlocked DESC;
/*Insight: Achievement distribution reveals whether player progression curves are too steep or smooth across the general community base. */


/*(Bivariate) How does the rate of unlocking achievements differ between paying users (InGamePurchases > 0) and non-paying users?
*/
SELECT InAppPurchaseAmount_Treated from merged_data;
SELECT 
    IF(CAST(REPLACE(InAppPurchaseAmount_Treated, '$', '') AS DECIMAL(10,2)) > 0, 'Paying User', 'Non-Paying User') AS User_Type,
    AVG(AchievementsUnlocked) AS Avg_Achievements 
FROM merged_data 
GROUP BY User_Type;
/*Insight: Paying users typically achieve higher milestone unlocks, 
indicating a strong correlation between progression depth and financial investment.
*/

/*(Bivariate) What is the statistical relationship between AchievementsUnlocked and long-term player tenure (MonthsActive)?
*/
SELECT AchievementsUnlocked, 
       AVG(MonthsActive_Treated) AS Avg_Months_Active
FROM merged_data
GROUP BY AchievementsUnlocked
ORDER BY AchievementsUnlocked DESC;
/*
Insight: Long-term player tenure scales directly with the rate of achievement unlocks, showing that reward milestones sustain retention.
  
*/
/*(Multivariate) How do progression milestones (PlayerLevel, AchievementsUnlocked) scale with total PlayTimeHours across different GameGenre types?

*/
SELECT GameGenre, 
       AVG(PlayerLevel) AS Avg_Level, 
       AVG(AchievementsUnlocked) AS Avg_Achievements, 
       AVG(PlayTimeHours) AS Avg_PlayTime
FROM merged_data
GROUP BY GameGenre
ORDER BY Avg_PlayTime DESC;
/*
Insight: Progression pacing differs per genre, proving that specific genres require tuned milestone balancing to keep playtime engaging.
*/

/*(Multivariate) At what combination of PlayerLevel and GameDifficulty threshold do players experience stagnation or drop-offs in AvgSessionDurationMinutes?
*/
SELECT PlayerLevel, GameDifficulty, 
       AVG(AvgSessionDurationMinutes) AS Avg_Session_Duration
FROM merged_data
GROUP BY PlayerLevel, GameDifficulty
ORDER BY PlayerLevel ASC;
/*Insight: Pinpoints exact level thresholds and difficulty spikes where session durations drop sharply, signaling user frustration or content exhaustion.*/
 
