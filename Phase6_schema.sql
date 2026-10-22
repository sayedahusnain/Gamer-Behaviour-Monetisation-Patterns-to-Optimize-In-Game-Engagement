create database player_analytics;
use player_analytics;
CREATE TABLE player_engagement (
    PlayerID VARCHAR(20),
    Age INT,
    Gender VARCHAR(20),
    Location VARCHAR(100),
    GameGenre VARCHAR(50),
    PlayTimeHours DECIMAL(10,2),
    PlayTimeHours_Treated DECIMAL(10,2),
    InGamePurchases DECIMAL(10,2),
    GameDifficulty VARCHAR(30),
    SessionsPerWeek INT,
    AvgSessionDurationMinutes INT,
    PlayerLevel INT,
    AchievementsUnlocked INT,
    AchievementsUnlocked_Treated INT,
    EngagementLevel VARCHAR(30)
);
show tables;
describe player_engagement;
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT PlayerID) AS unique_players
FROM player_engagement;
CREATE TABLE player_behaviour (
PlayerID INT,
Location VARCHAR(50),
GameMode VARCHAR(50),
PreferredPlaytimeWindow VARCHAR(50),
ItemCategory VARCHAR(50)
);
Show tables;
Describe player_behaviour;
create table player_monetisation (
PlayerID INT,
Location VARCHAR(100),
SpendingSegments VARCHAR(100),
InAppPurchaseAmount_Raw DECIMAL(10,2),
FirstPurchaseDaysAfterInstall_Raw DECIMAL(10,2),
PaymentMethod VARCHAR(20),
LastPurchaseDate DATETIME,
MonthsActive_Raw INT,
PurchaseFrequencyPerMonth_Treated DECIMAL(10,2),
PurchaseFrequencyPerMonth_Raw DECIMAL(10,2),
OfferResponseRate_Raw DECIMAL(10,10),
OfferResponseRate_Treated DECIMAL(10,10),
DiscountSensitivity INT,
LTV Decimal(10,2),
LTV_Treated Decimal(10,2),
InAppPurchaseAmount_Treated DECIMAL(10,2),
FirstPurchaseDaysAfterInstall_Treated DECIMAL(10,2),
MonthsActive_Treated Decimal(10,2)
);
Show tables;
describe player_monetisation;

CREATE DATABASE player_analytics;

USE player_analytics;


-- Drop existing tables if they already exist
DROP TABLE IF EXISTS player_engagement;
DROP TABLE IF EXISTS player_behaviour;
DROP TABLE IF EXISTS player_monetisation;


-- 1. Player Engagement Table
CREATE TABLE player_engagement (
    PlayerID VARCHAR(20),
    Age INT,
    Gender VARCHAR(20),
    Location VARCHAR(100),
    GameGenre VARCHAR(50),
    PlayTimeHours DECIMAL(10,2),
    PlayTimeHours_Treated DECIMAL(10,2),
    InGamePurchases DECIMAL(10,2),
    GameDifficulty VARCHAR(30),
    SessionsPerWeek INT,
    AvgSessionDurationMinutes INT,
    PlayerLevel INT,
    AchievementsUnlocked INT,
    AchievementsUnlocked_Treated INT,
    EngagementLevel VARCHAR(30)
);

SHOW TABLES;

DESCRIBE player_engagement;


-- 2. Check PlayerID
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT PlayerID) AS unique_players
FROM player_engagement;


-- 3. Player Behaviour Table
CREATE TABLE player_behaviour (
    PlayerID VARCHAR(20),
    Location VARCHAR(50),
    GameMode VARCHAR(50),
    PreferredPlaytimeWindow VARCHAR(50),
    ItemCategory VARCHAR(50)
);

SHOW TABLES;

DESCRIBE player_behaviour;


-- 4. Player Monetisation Table
CREATE TABLE player_monetisation (
    PlayerID VARCHAR(20),
    Location VARCHAR(100),
    SpendingSegments VARCHAR(100),
    InAppPurchaseAmount_Raw DECIMAL(10,2),
    FirstPurchaseDaysAfterInstall_Raw DECIMAL(10,2),
    PaymentMethod VARCHAR(20),
    LastPurchaseDate DATETIME,
    MonthsActive_Raw INT,
    PurchaseFrequencyPerMonth_Treated DECIMAL(10,2),
    PurchaseFrequencyPerMonth_Raw DECIMAL(10,2),
    OfferResponseRate_Raw DECIMAL(10,10),
    OfferResponseRate_Treated DECIMAL(10,10),
    DiscountSensitivity INT,
    LTV DECIMAL(10,2),
    LTV_Treated DECIMAL(10,2),
    InAppPurchaseAmount_Treated DECIMAL(10,2),
    FirstPurchaseDaysAfterInstall_Treated DECIMAL(10,2),
    MonthsActive_Treated DECIMAL(10,2)
);

SHOW TABLES;

DESCRIBE player_monetisation;

USE player_analytics;

LOAD DATA LOCAL INFILE '"C:\Users\sayedashaikh_\Downloads\Player_Engagement.csv.csv"'
INTO TABLE player_engagement
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
USE player_analytics;
LOAD DATA LOCAL INFILE 'C:\Users\sayedashaikh_\Downloads\Player_Engagement.csv.csv'
INTO TABLE player_engagement
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SHOW VARIABLES LIKE 'local_infile';
SELECT @@local_infile;


LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Player_Engagement.csv.csv'
INTO TABLE player_engagement
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM player_engagement;
SELECT *
FROM player_engagement
LIMIT 10;
SELECT COUNT(PlayerID) AS total_ids,
       COUNT(DISTINCT PlayerID) AS unique_players
FROM player_engagement;

TRUNCATE TABLE player_engagement;

SELECT COUNT(*) AS total_rows
FROM player_engagement;

LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Player_Engagement.csv.csv'
INTO TABLE player_engagement
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM player_engagement;

SELECT COUNT(PlayerID) AS total_ids,
       COUNT(DISTINCT PlayerID) AS unique_players
FROM player_engagement;

use player_analytics;

LOAD DATA LOCAL INFILE 'C:\Users\sayedashaikh_\Downloads\Player_behaviour.csv.csv'
INTO TABLE player_behaviour
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE player_behaviour;

LOAD DATA LOCAL INFILE 'C:\Users\sayedashaikh_\Downloads\Player_behaviour.csv.csv'
INTO TABLE player_behaviour
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

CREATE TABLE player_behaviour (
    PlayerID VARCHAR(20),
    Location VARCHAR(50),
    GameMode VARCHAR(50),
    PreferredPlaytimeWindow VARCHAR(50),
    ItemCategory VARCHAR(50)
);

USE player_analytics;

LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Player_behaviour.csv'
INTO TABLE player_behaviour
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Player_behaviour.csv'
INTO TABLE player_behaviour
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

USE player_analytics;

LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Player_behaviour.csv.csv'
INTO TABLE player_behaviour
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM player_behaviour;

SELECT COUNT(PlayerID) AS total_ids,
       COUNT(DISTINCT PlayerID) AS unique_players
FROM player_behaviour;


USE player_analytics;

LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Player_Monetisation.csv.csv'
INTO TABLE player_monetisation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select count(*) as total_rows from player_monetisation;

describe player_behaviour;

USE player_analytics;

DROP TABLE IF EXISTS merged_data;

CREATE TABLE merged_data (
    PlayerID VARCHAR(20),
    Age INT,
    Gender VARCHAR(20),
    Location VARCHAR(100),
    GameGenre VARCHAR(50),
    PlayTimeHours DECIMAL(10,2),
    PlayTimeHours_Treated DECIMAL(10,2),
    InGamePurchases DECIMAL(10,2),
    SessionsPerWeek INT,
    AvgSessionDurationMinutes INT,
    PlayerLevel INT,
    AchievementsUnlocked_Treated DECIMAL(10,2),
    EngagementLevel VARCHAR(30),
    GameDifficulty VARCHAR(30),
    AchievementsUnlocked INT,
    GameMode VARCHAR(50),
    PreferredPlaytimeWindow VARCHAR(50),
    ItemCategory VARCHAR(50),
    SpendingSegment VARCHAR(100),
    PaymentMethod VARCHAR(30),
    DiscountSensitivity INT,
    LastPurchaseDate DATETIME,
    PurchaseFrequencyPerMonth_Treated DECIMAL(10,2),
    OfferResponseRate_Treated DECIMAL(10,10),
    LTV_Treated DECIMAL(10,2),
    InAppPurchaseAmount_Treated DECIMAL(10,2),
    FirstPurchaseDaysAfterInstall_Treated DECIMAL(10,2),
    MonthsActive_Treated INT,
    LTV DECIMAL(10,2),
    InAppPurchaseAmount_Raw DECIMAL(10,2),
    FirstPurchaseDaysAfterInstall_Raw INT,
    MonthsActive_Raw INT,
    PurchaseFrequencyPerMonth_Raw DECIMAL(10,2),
    OfferResponseRate_Raw DECIMAL(10,10)
);

DESCRIBE merged_data;

LOAD DATA LOCAL INFILE 'C:/Users/sayedashaikh_/Downloads/Merged_data.csv.csv'
INTO TABLE merged_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM merged_data;

SELECT COUNT(PlayerID) AS total_ids,
       COUNT(DISTINCT PlayerID) AS unique_players
FROM merged_data;