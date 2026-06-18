"""
IPL Database Setup + Data Export
Imports CSV data via Python and exports dashboard JSON
Author: Som Shivsharan
"""

import mysql.connector
import csv
import json
import os
from datetime import datetime

print("Connecting to MySQL...")
conn = mysql.connector.connect(
    host="localhost", user="root", password="password", database="ipl_analysis"
)
cursor = conn.cursor()

# ─── DROP & RECREATE TABLES ──────────────────────────────
print("Creating tables...")
cursor.execute("DROP TABLE IF EXISTS deliveries")
cursor.execute("DROP TABLE IF EXISTS matches")

cursor.execute("""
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
)""")

cursor.execute("""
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
)""")
conn.commit()

# ─── IMPORT MATCHES ──────────────────────────────────────
print("Importing matches.csv...")
matches_sql = """INSERT INTO matches VALUES
    (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)"""

def safe_date(d):
    try:
        return datetime.strptime(d.strip(), "%Y-%m-%d").date()
    except:
        return None

def safe(v):
    v = v.strip()
    return None if v in ('', 'NA', 'N/A') else v

batch = []
with open("matches.csv", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    for row in reader:
        batch.append((
            int(row["id"]),
            safe(row["season"]),
            safe(row["city"]),
            safe_date(row["date"]),
            safe(row["match_type"]),
            safe(row["player_of_match"]),
            safe(row["venue"]),
            safe(row["team1"]),
            safe(row["team2"]),
            safe(row["toss_winner"]),
            safe(row["toss_decision"]),
            safe(row["winner"]),
            safe(row["result"]),
            safe(row["result_margin"]),
            safe(row["target_runs"]),
            safe(row["target_overs"]),
            safe(row["super_over"]),
            safe(row["method"]),
            safe(row["umpire1"]),
            safe(row["umpire2"]),
        ))
        if len(batch) >= 200:
            cursor.executemany(matches_sql, batch)
            batch = []
    if batch:
        cursor.executemany(matches_sql, batch)
conn.commit()
print(f"  Matches imported!")

# ─── IMPORT DELIVERIES ───────────────────────────────────
print("Importing deliveries.csv (this may take a minute)...")
deliveries_sql = """INSERT INTO deliveries VALUES
    (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)"""

batch = []
count = 0
with open("deliveries.csv", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    for row in reader:
        batch.append((
            int(row["match_id"]),
            int(row["inning"]),
            safe(row["batting_team"]),
            safe(row["bowling_team"]),
            int(row["over"]),
            int(row["ball"]),
            safe(row["batter"]),
            safe(row["bowler"]),
            safe(row["non_striker"]),
            int(row["batsman_runs"]),
            int(row["extra_runs"]),
            int(row["total_runs"]),
            safe(row["extras_type"]),
            int(row["is_wicket"]),
            safe(row["player_dismissed"]),
            safe(row["dismissal_kind"]),
            safe(row["fielder"]),
        ))
        count += 1
        if len(batch) >= 1000:
            cursor.executemany(deliveries_sql, batch)
            batch = []
    if batch:
        cursor.executemany(deliveries_sql, batch)
conn.commit()
print(f"  Deliveries imported: {count}")

# ─── EXPORT DASHBOARD DATA ───────────────────────────────
print("Exporting dashboard JSON...")
cursor = conn.cursor(dictionary=True)
data = {}

cursor.execute("SELECT COUNT(*) AS total_matches, COUNT(DISTINCT season) AS total_seasons, COUNT(DISTINCT team1) AS total_teams, (SELECT COUNT(*) FROM deliveries) AS total_deliveries FROM matches")
data["kpis"] = cursor.fetchone()

cursor.execute("""
    SELECT batter AS name, SUM(batsman_runs) AS total_runs,
    COUNT(DISTINCT match_id) AS matches,
    SUM(CASE WHEN batsman_runs=6 THEN 1 ELSE 0 END) AS sixes,
    SUM(CASE WHEN batsman_runs=4 THEN 1 ELSE 0 END) AS fours
    FROM deliveries GROUP BY batter ORDER BY total_runs DESC LIMIT 10
""")
data["top_batsmen"] = cursor.fetchall()

cursor.execute("""
    SELECT bowler AS name, COUNT(*) AS wickets, COUNT(DISTINCT match_id) AS matches
    FROM deliveries
    WHERE is_wicket=1 AND dismissal_kind NOT IN ('run out','retired hurt','obstructing the field')
    GROUP BY bowler ORDER BY wickets DESC LIMIT 10
""")
data["top_bowlers"] = cursor.fetchall()

cursor.execute("""
    SELECT winner AS team, COUNT(*) AS wins FROM matches
    WHERE winner IS NOT NULL GROUP BY winner ORDER BY wins DESC LIMIT 10
""")
data["team_wins"] = cursor.fetchall()

cursor.execute("""
    SELECT m.season, COUNT(DISTINCT m.id) AS matches,
    SUM(d.total_runs) AS total_runs,
    SUM(CASE WHEN d.batsman_runs=6 THEN 1 ELSE 0 END) AS sixes
    FROM matches m JOIN deliveries d ON m.id=d.match_id
    GROUP BY m.season ORDER BY m.season
""")
data["season_stats"] = cursor.fetchall()

cursor.execute("""
    SELECT toss_decision, COUNT(*) AS total,
    SUM(CASE WHEN toss_winner=winner THEN 1 ELSE 0 END) AS won_match
    FROM matches WHERE winner IS NOT NULL AND toss_decision IN ('bat','field')
    GROUP BY toss_decision
""")
data["toss_analysis"] = cursor.fetchall()

cursor.execute("""
    SELECT player_of_match AS name, COUNT(*) AS awards FROM matches
    WHERE player_of_match IS NOT NULL GROUP BY player_of_match
    ORDER BY awards DESC LIMIT 10
""")
data["pom_awards"] = cursor.fetchall()

cursor.execute("""
    SELECT city, COUNT(*) AS matches FROM matches
    WHERE city IS NOT NULL GROUP BY city ORDER BY matches DESC LIMIT 10
""")
data["city_matches"] = cursor.fetchall()

cursor.execute("""
    SELECT m1.season, m1.winner AS champion FROM matches m1
    WHERE m1.id=(SELECT MAX(m2.id) FROM matches m2 WHERE m2.season=m1.season)
    AND m1.winner IS NOT NULL ORDER BY m1.season
""")
data["champions"] = cursor.fetchall()

os.makedirs("dashboard", exist_ok=True)
with open("dashboard/ipl_data.json", "w") as f:
    json.dump(data, f, indent=2, default=str)

print("SUCCESS! dashboard/ipl_data.json created")
for k, v in data.items():
    print(f"  {k}: {len(v) if isinstance(v, list) else v}")

cursor.close()
conn.close()
