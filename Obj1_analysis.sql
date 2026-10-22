use player_analytics;
show tables;
describe merged_data;
show columns from merged_data;
select count(*) from merged_data;
select count(*) from player_behavior;
select count(*) from player_engagement;
select count(*) from player_monetization;
/* Objective 1: Identify high-engagement game modes, genres, and playtime windows to guide game design and live events.
(Univariate) What is the overall distribution of players across different GameGenre and GameMode categories?*/
select GameGenre,GameMode,count(*) AS "Total Player"
from merged_data 
group by GameGenre,GameMode
order by "Total Player" 
desc;
/*(Bivariate) How does GameMode (Solo vs. Multiplayer) directly impact the average PlayTimeHours?*/
select GameMode ,avg (PlayTimeHours) as avg_playtime_hour
from merged_data
group by GameMode 
;

/*(Bivariate) Which PreferredPlaytimeWindow is associated with the highest average SessionsPerWeek?*/
select PreferredPlaytimeWindow,AVG(SessionsPerWeek) as Avg_Session_Per_Week,Count(*)  as Total_Player
from merged_data
group by PreferredPlaytimeWindow
order by Avg_Session_Per_Week
desc;
/*(Multivariate) How do combinations of GameMode and PreferredPlaytimeWindow interact to generate the highest AvgSessionDurationMinutes? */
select GameMode,PreferredPlaytimeWindow ,max(AvgSessionDurationMinutes)  as highest_avg_session_per_min,count(*) as Total_Player
from merged_data
group by GameMode,PreferredPlaytimeWindow
order by highest_avg_session_per_min desc	;

/*(Multivariate) How does player distribution across GameDifficulty levels vary by GameGenre, and which specific combinations achieve the highest EngagementLevel?  */
SELECT GameGenre, GameDifficulty, EngagementLevel, COUNT(*) AS Total_Players
FROM merged_data
GROUP BY GameGenre, GameDifficulty, EngagementLevel
ORDER BY Total_Players DESC;
