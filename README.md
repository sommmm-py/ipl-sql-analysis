# 🏏 IPL Data Analysis — SQL Project

[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Dataset](https://img.shields.io/badge/Dataset-Kaggle-20BEFF?style=for-the-badge&logo=kaggle&logoColor=white)](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

An end-to-end **SQL Data Analysis project** on IPL (Indian Premier League) cricket data from **2008 to 2024**. This project demonstrates real-world SQL skills including aggregations, subqueries, JOINs, window functions, and business-driven insights.

---

## 📊 Dataset

| File | Description | Rows |
|---|---|---|
| `matches.csv` | Match-level data (teams, toss, winner, venue) | 1,095 |
| `deliveries.csv` | Ball-by-ball delivery data | 2,60,920 |

**Source:** [IPL Complete Dataset — Kaggle](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)

> **Interview Answer:** *"I used a publicly available IPL dataset from Kaggle — it is a trusted platform used by data scientists and analysts worldwide to share real-world datasets."*

---

## 🔍 Analysis Covered (14 SQL Queries)

| # | Analysis | SQL Concepts Used |
|---|---|---|
| 1 | 🏆 Season-wise Champions | Subquery, GROUP BY, HAVING |
| 2 | 🥇 Most Successful Teams All Time | GROUP BY, ORDER BY, COUNT |
| 3 | 🏏 Top 10 Run Scorers | SUM, COUNT DISTINCT, CASE WHEN |
| 4 | 🎳 Top 10 Wicket Takers | Filtering NULLs, COUNT, GROUP BY |
| 5 | 🎲 Toss Win vs Match Win Correlation | CASE WHEN, percentage calculation |
| 6 | 🌟 Most Player of the Match Awards | GROUP_CONCAT, COUNT |
| 7 | 🏟️ Best Venues (Most Matches) | GROUP BY multiple cols, CASE WHEN |
| 8 | 📅 Season-wise Statistics | JOIN, AVG, nested subquery |
| 9 | 💥 Biggest Wins by Runs | CASE WHEN, ORDER BY DESC |
| 10 | ⚡ Super Over Matches | Subquery with IN |
| 11 | 6️⃣ Most Sixes Hit | CASE WHEN aggregation |
| 12 | 🎯 Most Economical Bowlers | Economy Rate formula, HAVING |
| 13 | ⚔️ Head-to-Head: MI vs CSK | Multi-condition WHERE |
| 14 | 🗺️ City-wise Match Distribution | GROUP BY, COUNT, ORDER BY |

---

## 🛠️ Tech Stack

- **Database:** MySQL 8.0
- **Language:** SQL
- **Dataset Source:** Kaggle (Public)
- **Tools:** MySQL Workbench / MySQL CLI

---

## 🚀 How to Run

### 1. Clone the Repository
```bash
git clone https://github.com/sommmm-py/ipl-sql-analysis.git
cd ipl-sql-analysis
```

### 2. Download Dataset
Download the dataset from Kaggle:
👉 [IPL Complete Dataset](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)

Place `matches.csv` and `deliveries.csv` inside the project folder.

### 3. Setup Database & Import Data
```bash
mysql -u root -p --local-infile=1 < setup.sql
```

### 4. Run Analysis Queries
```bash
mysql -u root -p ipl_analysis < analysis_queries.sql
```

---

## 📈 Key Insights Found

- 🏆 **Mumbai Indians** have the most IPL titles — most dominant team in history
- 🏏 **Virat Kohli** is the all-time leading run scorer in IPL history
- 🎳 **Lasith Malinga** is among the top wicket-takers of all time
- 🎲 **Winning the toss and choosing to field** gives a slight advantage (~52% win rate)
- 🌆 **Mumbai** hosts the most IPL matches — highest home advantage
- ⚡ **Super Overs** have decided some of the most thrilling matches

---

## 📁 Project Structure

```
ipl-sql-analysis/
├── matches.csv              # Raw match data (from Kaggle)
├── deliveries.csv           # Ball-by-ball data (from Kaggle)
├── setup.sql                # Database & table creation + data import
├── analysis_queries.sql     # All 14 analysis queries
└── README.md                # Project documentation
```

---

## 👨‍💻 Author

**Som Shivsharan**
📍 Navi Mumbai, Maharashtra, India
📧 somshivsharan@gmail.com
🔗 [LinkedIn](https://www.linkedin.com/in/som-shivsharan-ba627636a)
🐙 [GitHub](https://github.com/sommmm-py)

---

## 🛡️ License
This project is licensed under the MIT License.
