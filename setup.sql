USE ipl_analysis;

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS matches;

-- matches: id,season,city,date,match_type,player_of_match,venue,team1,team2,toss_winner,toss_decision,winner,result,result_margin,target_runs,target_overs,super_over,method,umpire1,umpire2
CREATE TABLE matches (
    id INT PRIMARY KEY,
    season VARCHAR(10),
    city VARCHAR(100),
    date DATE,
    match_type VARCHAR(50),
    player_of_match VARCHAR(100),
    venue VARCHAR(200),
    team1 VARCHAR(100),
    team2 VARCHAR(100),
    toss_winner VARCHAR(100),
    toss_decision VARCHAR(20),
    winner VARCHAR(100),
    result VARCHAR(50),
    result_margin VARCHAR(20),
    target_runs VARCHAR(20),
    target_overs VARCHAR(20),
    super_over VARCHAR(5),
    method VARCHAR(20),
    umpire1 VARCHAR(100),
    umpire2 VARCHAR(100)
);

-- deliveries: match_id,inning,batting_team,bowling_team,over,ball,batter,bowler,non_striker,batsman_runs,extra_runs,total_runs,extras_type,is_wicket,player_dismissed,dismissal_kind,fielder
CREATE TABLE deliveries (
    match_id INT,
    inning INT,
    batting_team VARCHAR(100),
    bowling_team VARCHAR(100),
    over_num INT,
    ball INT,
    batter VARCHAR(100),
    bowler VARCHAR(100),
    non_striker VARCHAR(100),
    batsman_runs INT,
    extra_runs INT,
    total_runs INT,
    extras_type VARCHAR(50),
    is_wicket INT,
    player_dismissed VARCHAR(100),
    dismissal_kind VARCHAR(100),
    fielder VARCHAR(100)
);

LOAD DATA LOCAL INFILE 'C:/Users/somsh/.gemini/antigravity-ide/scratch/ipl-sql-analysis/matches.csv'
INTO TABLE matches
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, season, city, @dt, match_type, player_of_match, venue, team1, team2, toss_winner, toss_decision, winner, result, result_margin, target_runs, target_overs, super_over, method, umpire1, umpire2)
SET date = STR_TO_DATE(@dt, '%Y-%m-%d');

LOAD DATA LOCAL INFILE 'C:/Users/somsh/.gemini/antigravity-ide/scratch/ipl-sql-analysis/deliveries.csv'
INTO TABLE deliveries
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(match_id, inning, batting_team, bowling_team, over_num, ball, batter, bowler, non_striker, batsman_runs, extra_runs, total_runs, @ext_type, is_wicket, @dismissed, @dismissal, @fielder)
SET extras_type    = NULLIF(@ext_type, ''),
    player_dismissed = NULLIF(@dismissed, ''),
    dismissal_kind   = NULLIF(@dismissal, ''),
    fielder          = NULLIF(@fielder, '');

SELECT 'Import complete!' AS Status;
SELECT COUNT(*) AS total_matches FROM matches;
SELECT COUNT(*) AS total_deliveries FROM deliveries;
SELECT DISTINCT toss_decision FROM matches LIMIT 5;
SELECT DISTINCT winner FROM matches WHERE winner IS NOT NULL LIMIT 5;
