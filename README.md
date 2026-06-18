# 🏏 IPL Analytics — SQL + Interactive Dashboard

[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Python](https://img.shields.io/badge/Python-3.9+-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES6-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
[![Dataset](https://img.shields.io/badge/Dataset-Kaggle-20BEFF?style=for-the-badge&logo=kaggle&logoColor=white)](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

An **end-to-end Data Analytics project** on IPL cricket data (2008–2024) featuring **14 SQL analysis queries** and a **live interactive web dashboard** — built to demonstrate real-world data analyst skills.

🚀 **[Live Interactive Dashboard →](https://sommmm-py.github.io/ipl-sql-analysis/dashboard/index.html)**

---

## 📊 Dataset

| File | Description | Rows |
|---|---|---|
| `matches.csv` | Match-level data (teams, toss, winner, venue) | **1,095** |
| `deliveries.csv` | Ball-by-ball delivery data | **2,60,920** |

**Source:** [IPL Complete Dataset — Kaggle](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)

> **Interview Answer:** *"I used a publicly available IPL dataset from Kaggle — the most trusted platform used by data scientists worldwide to share real-world datasets."*

---

## 🖥️ Live Dashboard Preview

The interactive dashboard includes:
- 📈 **Season-wise Runs Trend** — Dual axis line chart (Runs + Sixes per season)
- 🏆 **Team Wins Breakdown** — Doughnut chart of all-time wins
- 🏏 **Top 10 Run Scorers** — Horizontal bar chart
- 🎳 **Top 10 Wicket Takers** — Horizontal bar chart
- 🎲 **Toss Win Analysis** — Pie chart (bat vs field win%)
- ⭐ **Player of the Match Leaders** — Bar chart
- 🗺️ **City-wise Matches** — Bar chart
- 🏆 **Season Champions Table** — All IPL winners
- 📋 **Top Batsmen Stats Table** — Runs, 4s, 6s, Matches

---

## 🔍 SQL Analysis (14 Queries)

| # | Analysis | SQL Concepts |
|---|---|---|
| 1 | Season-wise Champions | Correlated Subquery |
| 2 | Most Successful Teams | GROUP BY, COUNT |
| 3 | Top 10 Run Scorers | SUM, CASE WHEN, COUNT DISTINCT |
| 4 | Top 10 Wicket Takers | NULL filtering, COUNT |
| 5 | Toss Win vs Match Win % | CASE WHEN, % calculation |
| 6 | Most Player of the Match | GROUP_CONCAT |
| 7 | Best Venues | Multi-col GROUP BY |
| 8 | Season-wise Statistics | JOIN, AVG, Nested Subquery |
| 9 | Biggest Wins by Runs | ORDER BY DESC |
| 10 | Super Over Matches | Subquery with IN |
| 11 | Most Sixes Hit | CASE WHEN Aggregation |
| 12 | Most Economical Bowlers | Economy formula, HAVING |
| 13 | MI vs CSK Head-to-Head | Multi-condition WHERE |
| 14 | City-wise Match Distribution | GROUP BY, COUNT |

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| **Database** | MySQL 8.0 |
| **Data Processing** | Python, Pandas |
| **Query Language** | SQL |
| **Dashboard** | HTML5, CSS3, JavaScript ES6 |
| **Charts** | Chart.js 4.4 |
| **Deployment** | GitHub Pages |

---

## 🚀 How to Run Locally

### 1. Clone the Repository
```bash
git clone https://github.com/sommmm-py/ipl-sql-analysis.git
cd ipl-sql-analysis
```

### 2. Download Dataset from Kaggle
👉 [IPL Complete Dataset](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)

Place `matches.csv` and `deliveries.csv` in the project root.

### 3. Install Dependencies
```bash
pip install mysql-connector-python
```

### 4. Setup DB + Export Data
```bash
python export_data.py
```
This will:
- Create `ipl_analysis` database in MySQL
- Import all 1,095 matches and 2,60,920 deliveries
- Export dashboard data to `dashboard/ipl_data.json`

### 5. Run SQL Analysis
```bash
# View all 14 analysis queries
mysql -u root -p ipl_analysis < analysis_queries.sql
```

### 6. View Dashboard Locally
```bash
python -m http.server 8000
```
Then open: `http://localhost:8000/dashboard/`

---

## 📈 Key Insights

- 🏆 **Mumbai Indians** — Most IPL titles, most dominant team
- 🏏 **Virat Kohli** — All-time leading run scorer in IPL
- 🎳 **DJ Bravo** — Among the top wicket takers
- 🎲 **Fielding first** gives ~52% win advantage after winning toss
- 🌆 **Mumbai** hosts the most IPL matches (173 matches)
- 📅 Dataset spans **17 seasons** (2008–2024)

---

## 📁 Project Structure

```
ipl-sql-analysis/
├── matches.csv              # Raw match data (Kaggle)
├── deliveries.csv           # Ball-by-ball data (Kaggle)
├── export_data.py           # Python: DB setup + JSON export
├── setup.sql                # SQL: Table creation reference
├── analysis_queries.sql     # 14 SQL analysis queries
├── dashboard/
│   ├── index.html           # Dashboard UI
│   ├── styles.css           # Dark/Light theme styles
│   ├── app.js               # Chart.js + data rendering
│   └── ipl_data.json        # Exported dashboard data
└── README.md
```

---

## 👨‍💻 Author

**Som Shivsharan** — Aspiring Data Analyst
📍 Navi Mumbai, Maharashtra, India
📧 [somshivsharan@gmail.com](mailto:somshivsharan@gmail.com)
🔗 [LinkedIn](https://www.linkedin.com/in/som-shivsharan-ba627636a) | [GitHub](https://github.com/sommmm-py)

---

## 🛡️ License
Licensed under the MIT License.
