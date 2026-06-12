-- ============================================================
-- IPL DATA ANALYSIS — SQL QUERIES
-- Dataset: IPL Complete Dataset 2008-2020 (Kaggle)
-- Author : Som Shivsharan
-- GitHub : https://github.com/sommmm-py
-- ============================================================

USE ipl_analysis;

-- ============================================================
-- 1. SEASON-WISE CHAMPIONS
-- ============================================================
SELECT 
    season,
    winner AS champion,
    COUNT(*) AS total_wins
FROM matches
WHERE winner != ''
GROUP BY season, winner
HAVING total_wins = (
    SELECT MAX(cnt)
    FROM (
        SELECT season AS s, winner AS w, COUNT(*) AS cnt
        FROM matches
        WHERE winner != ''
        GROUP BY season, winner
    ) sub
    WHERE sub.s = matches.season
)
ORDER BY season;

-- ============================================================
-- 2. MOST SUCCESSFUL TEAMS (ALL TIME WINS)
-- ============================================================
SELECT 
    winner AS team,
    COUNT(*) AS total_wins
FROM matches
WHERE winner != ''
GROUP BY winner
ORDER BY total_wins DESC
LIMIT 10;

-- ============================================================
-- 3. TOP 10 RUN SCORERS (ALL TIME)
-- ============================================================
SELECT 
    batsman,
    SUM(batsman_runs) AS total_runs,
    COUNT(DISTINCT match_id) AS matches_played,
    ROUND(SUM(batsman_runs) / COUNT(DISTINCT match_id), 2) AS avg_runs_per_match,
    MAX(batsman_runs) AS highest_in_a_match,
    SUM(CASE WHEN batsman_runs = 4 THEN 1 ELSE 0 END) AS total_fours,
    SUM(CASE WHEN batsman_runs = 6 THEN 1 ELSE 0 END) AS total_sixes
FROM deliveries
GROUP BY batsman
ORDER BY total_runs DESC
LIMIT 10;

-- ============================================================
-- 4. TOP 10 WICKET TAKERS (ALL TIME)
-- ============================================================
SELECT 
    bowler,
    COUNT(*) AS total_wickets,
    COUNT(DISTINCT match_id) AS matches_played,
    ROUND(COUNT(*) / COUNT(DISTINCT match_id), 2) AS avg_wickets_per_match
FROM deliveries
WHERE dismissal_kind NOT IN ('run out', 'retired hurt', 'obstructing the field')
  AND dismissal_kind IS NOT NULL
GROUP BY bowler
ORDER BY total_wickets DESC
LIMIT 10;

-- ============================================================
-- 5. TOSS WIN vs MATCH WIN CORRELATION
-- ============================================================
SELECT 
    toss_decision,
    COUNT(*) AS total_matches,
    SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS toss_winner_won,
    ROUND(SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS win_percentage
FROM matches
WHERE winner != ''
GROUP BY toss_decision;

-- ============================================================
-- 6. MOST PLAYER OF THE MATCH AWARDS
-- ============================================================
SELECT 
    player_of_match,
    COUNT(*) AS pom_awards,
    GROUP_CONCAT(DISTINCT season ORDER BY season) AS seasons_won
FROM matches
WHERE player_of_match IS NOT NULL AND player_of_match != ''
GROUP BY player_of_match
ORDER BY pom_awards DESC
LIMIT 10;

-- ============================================================
-- 7. BEST VENUES (MOST MATCHES HOSTED)
-- ============================================================
SELECT 
    venue,
    city,
    COUNT(*) AS matches_hosted,
    SUM(CASE WHEN result = 'runs' THEN 1 ELSE 0 END) AS bat_first_wins,
    SUM(CASE WHEN result = 'wickets' THEN 1 ELSE 0 END) AS field_first_wins
FROM matches
WHERE result != 'no result'
GROUP BY venue, city
ORDER BY matches_hosted DESC
LIMIT 10;

-- ============================================================
-- 8. SEASON-WISE STATISTICS
-- ============================================================
SELECT 
    m.season,
    COUNT(DISTINCT m.id) AS total_matches,
    ROUND(AVG(d.total_runs_per_match), 2) AS avg_runs_per_match,
    SUM(d.total_sixes_in_match) AS total_sixes
FROM matches m
JOIN (
    SELECT 
        match_id,
        SUM(total_runs) AS total_runs_per_match,
        SUM(CASE WHEN batsman_runs = 6 THEN 1 ELSE 0 END) AS total_sixes_in_match
    FROM deliveries
    GROUP BY match_id
) d ON m.id = d.match_id
GROUP BY m.season
ORDER BY m.season;

-- ============================================================
-- 9. BIGGEST WINS BY RUNS (TOP 10)
-- ============================================================
SELECT 
    season,
    date,
    winner,
    CASE WHEN team1 = winner THEN team2 ELSE team1 END AS loser,
    win_by_runs AS margin,
    venue
FROM matches
WHERE win_by_runs > 0
ORDER BY win_by_runs DESC
LIMIT 10;

-- ============================================================
-- 10. SUPER OVER MATCHES
-- ============================================================
SELECT 
    m.season,
    m.date,
    m.team1,
    m.team2,
    m.winner,
    m.venue
FROM matches m
WHERE m.id IN (
    SELECT DISTINCT match_id 
    FROM deliveries 
    WHERE is_super_over = 1
)
ORDER BY m.season, m.date;

-- ============================================================
-- 11. MOST SIXES HIT (BATSMEN)
-- ============================================================
SELECT 
    batsman,
    SUM(CASE WHEN batsman_runs = 6 THEN 1 ELSE 0 END) AS total_sixes,
    SUM(CASE WHEN batsman_runs = 4 THEN 1 ELSE 0 END) AS total_fours
FROM deliveries
GROUP BY batsman
ORDER BY total_sixes DESC
LIMIT 10;

-- ============================================================
-- 12. MOST ECONOMICAL BOWLERS (MIN 50 OVERS BOWLED)
-- ============================================================
SELECT 
    bowler,
    COUNT(*) AS total_balls,
    ROUND(COUNT(*) / 6, 1) AS total_overs,
    SUM(total_runs) AS runs_given,
    ROUND(SUM(total_runs) * 6.0 / COUNT(*), 2) AS economy_rate,
    COUNT(CASE WHEN dismissal_kind NOT IN ('run out','retired hurt') 
               AND dismissal_kind IS NOT NULL THEN 1 END) AS wickets
FROM deliveries
GROUP BY bowler
HAVING total_overs >= 50
ORDER BY economy_rate ASC
LIMIT 10;

-- ============================================================
-- 13. HEAD TO HEAD - MUMBAI INDIANS vs CSK
-- ============================================================
SELECT 
    winner,
    COUNT(*) AS wins
FROM matches
WHERE (team1 = 'Mumbai Indians' AND team2 = 'Chennai Super Kings')
   OR (team1 = 'Chennai Super Kings' AND team2 = 'Mumbai Indians')
GROUP BY winner;

-- ============================================================
-- 14. CITY-WISE MATCHES DISTRIBUTION
-- ============================================================
SELECT 
    city,
    COUNT(*) AS matches_played
FROM matches
WHERE city IS NOT NULL AND city != ''
GROUP BY city
ORDER BY matches_played DESC
LIMIT 15;
