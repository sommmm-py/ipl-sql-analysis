USE ipl_analysis;

-- Drop tables if exist
DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS matches;

-- Create matches table
CREATE TABLE matches (
    id INT PRIMARY KEY,
    season INT,
    city VARCHAR(100),
    date DATE,
    team1 VARCHAR(100),
    team2 VARCHAR(100),
    toss_winner VARCHAR(100),
    toss_decision VARCHAR(20),
    result VARCHAR(50),
    dl_applied INT,
    winner VARCHAR(100),
    win_by_runs INT,
    win_by_wickets INT,
    player_of_match VARCHAR(100),
    venue VARCHAR(200),
    umpire1 VARCHAR(100),
    umpire2 VARCHAR(100),
    umpire3 VARCHAR(100)
);

-- Create deliveries table
CREATE TABLE deliveries (
    match_id INT,
    inning INT,
    batting_team VARCHAR(100),
    bowling_team VARCHAR(100),
    over_num INT,
    ball INT,
    batsman VARCHAR(100),
    non_striker VARCHAR(100),
    bowler VARCHAR(100),
    is_super_over INT,
    wide_runs INT,
    bye_runs INT,
    legbye_runs INT,
    noball_runs INT,
    penalty_runs INT,
    batsman_runs INT,
    extra_runs INT,
    total_runs INT,
    player_dismissed VARCHAR(100),
    dismissal_kind VARCHAR(100),
    fielder VARCHAR(100)
);

-- Load matches data
LOAD DATA LOCAL INFILE 'C:/Users/somsh/.gemini/antigravity-ide/scratch/ipl-sql-analysis/matches.csv'
INTO TABLE matches
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id, season, city, @date_val, team1, team2, toss_winner, toss_decision, result, dl_applied, winner, win_by_runs, win_by_wickets, player_of_match, venue, umpire1, umpire2, umpire3)
SET date = STR_TO_DATE(@date_val, '%Y-%m-%d');

-- Load deliveries data
LOAD DATA LOCAL INFILE 'C:/Users/somsh/.gemini/antigravity-ide/scratch/ipl-sql-analysis/deliveries.csv'
INTO TABLE deliveries
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(match_id, inning, batting_team, bowling_team, over_num, ball, batsman, non_striker, bowler, is_super_over, wide_runs, bye_runs, legbye_runs, noball_runs, penalty_runs, batsman_runs, extra_runs, total_runs, @dismissed, @dismissal, @fielder)
SET player_dismissed = NULLIF(@dismissed, ''),
    dismissal_kind = NULLIF(@dismissal, ''),
    fielder = NULLIF(@fielder, '');

SELECT 'Tables created and data imported!' AS Status;
SELECT COUNT(*) AS total_matches FROM matches;
SELECT COUNT(*) AS total_deliveries FROM deliveries;
