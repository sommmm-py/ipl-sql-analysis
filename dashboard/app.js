// IPL Analytics Dashboard — Controller
// Author: Som Shivsharan | github.com/sommmm-py

let appData = null;

document.addEventListener("DOMContentLoaded", () => {
  initTheme();
  loadData();
  setupEventListeners();
});

// ─── THEME ───────────────────────────────────────────
function initTheme() {
  const saved = localStorage.getItem("ipl-theme") || "dark";
  document.documentElement.setAttribute("data-theme", saved);
  updateThemeIcon(saved);
}

function updateThemeIcon(theme) {
  const btn = document.getElementById("theme-toggle");
  if (!btn) return;
  btn.querySelector(".icon-sun").style.display = theme === "dark" ? "block" : "none";
  btn.querySelector(".icon-moon").style.display = theme === "dark" ? "none" : "block";
}

function setupEventListeners() {
  document.getElementById("theme-toggle").addEventListener("click", () => {
    const cur = document.documentElement.getAttribute("data-theme");
    const next = cur === "dark" ? "light" : "dark";
    document.documentElement.setAttribute("data-theme", next);
    localStorage.setItem("ipl-theme", next);
    updateThemeIcon(next);
    if (appData) renderAllCharts();
  });
}

// ─── DATA LOAD ───────────────────────────────────────
async function loadData() {
  try {
    const res = await fetch("ipl_data.json");
    if (!res.ok) throw new Error("Fetch failed");
    appData = await res.json();
    renderKPIs();
    renderAllCharts();
    renderTables();
  } catch (err) {
    console.error(err);
    showError();
  }
}

function showError() {
  document.querySelector(".main").insertAdjacentHTML("afterbegin", `
    <div style="background:rgba(239,68,68,0.1);border:1px solid rgba(239,68,68,0.4);border-radius:12px;padding:1.5rem;margin-bottom:1.5rem;color:#ef4444;">
      <strong>⚠️ Data Source Offline</strong><br/>
      <span style="font-size:0.9rem;opacity:0.8;">Run a local server to view this dashboard: <code>python -m http.server 8000</code> then open <code>http://localhost:8000/dashboard</code></span>
    </div>`);
}

// ─── KPIs ─────────────────────────────────────────────
function renderKPIs() {
  const k = appData.kpis;
  document.getElementById("kpi-matches").textContent = Number(k.total_matches).toLocaleString();
  document.getElementById("kpi-seasons").textContent = k.total_seasons;
  document.getElementById("kpi-teams").textContent = k.total_teams;
  document.getElementById("kpi-deliveries").textContent = Number(k.total_deliveries).toLocaleString();
}

// ─── CHARTS ───────────────────────────────────────────
const charts = {};

function isDark() { return document.documentElement.getAttribute("data-theme") === "dark"; }

function chartColors() {
  return {
    text: isDark() ? "#94a3b8" : "#475569",
    grid: isDark() ? "rgba(255,255,255,0.06)" : "rgba(0,0,0,0.05)",
    bg: isDark() ? "#1e293b" : "#fff",
  };
}

function destroyChart(id) {
  if (charts[id]) { charts[id].destroy(); delete charts[id]; }
}

function renderAllCharts() {
  renderSeasonChart();
  renderTeamWinsChart();
  renderBatsmenChart();
  renderBowlersChart();
  renderTossChart();
  renderPomChart();
  renderCityChart();
}

// 1. Season-wise Runs Trend
function renderSeasonChart() {
  destroyChart("season");
  const c = chartColors();
  const data = appData.season_stats;
  charts["season"] = new Chart(document.getElementById("seasonChart"), {
    type: "line",
    data: {
      labels: data.map(d => d.season),
      datasets: [
        {
          label: "Total Runs",
          data: data.map(d => d.total_runs),
          borderColor: "#f97316",
          backgroundColor: "rgba(249,115,22,0.12)",
          fill: true, tension: 0.4, borderWidth: 3, pointRadius: 4,
          yAxisID: "y"
        },
        {
          label: "Total Sixes",
          data: data.map(d => d.sixes),
          borderColor: "#3b82f6",
          backgroundColor: "transparent",
          borderDash: [5,5], tension: 0.4, borderWidth: 2, pointRadius: 3,
          yAxisID: "y1"
        }
      ]
    },
    options: {
      responsive: true, maintainAspectRatio: false,
      plugins: { legend: { labels: { color: c.text, font: { family: "Outfit" } } } },
      scales: {
        x: { grid: { color: c.grid }, ticks: { color: c.text, font: { family: "Outfit" } } },
        y: { position: "left", grid: { color: c.grid }, ticks: { color: c.text, font: { family: "Outfit" }, callback: v => v.toLocaleString() } },
        y1: { position: "right", grid: { drawOnChartArea: false }, ticks: { color: c.text, font: { family: "Outfit" } } }
      }
    }
  });
}

// 2. Team Wins
function renderTeamWinsChart() {
  destroyChart("teamWins");
  const c = chartColors();
  const data = appData.team_wins;
  const palette = ["#f97316","#3b82f6","#10b981","#f59e0b","#8b5cf6","#ef4444","#06b6d4","#ec4899","#84cc16","#a78bfa"];
  charts["teamWins"] = new Chart(document.getElementById("teamWinsChart"), {
    type: "doughnut",
    data: {
      labels: data.map(d => d.team),
      datasets: [{ data: data.map(d => d.wins), backgroundColor: palette, borderWidth: 2, borderColor: isDark() ? "#1e293b" : "#fff" }]
    },
    options: {
      responsive: true, maintainAspectRatio: false,
      plugins: {
        legend: { position: "right", labels: { color: c.text, font: { family: "Outfit", size: 11 }, padding: 10 } }
      },
      cutout: "60%"
    }
  });
}

// 3. Top Batsmen
function renderBatsmenChart() {
  destroyChart("batsmen");
  const c = chartColors();
  const data = [...appData.top_batsmen].reverse();
  charts["batsmen"] = new Chart(document.getElementById("batsmenChart"), {
    type: "bar",
    data: {
      labels: data.map(d => d.name.split(" ").pop()),
      datasets: [{
        label: "Total Runs",
        data: data.map(d => d.total_runs),
        backgroundColor: "rgba(249,115,22,0.8)",
        borderColor: "#f97316",
        borderWidth: 1, borderRadius: 6
      }]
    },
    options: {
      indexAxis: "y",
      responsive: true, maintainAspectRatio: false,
      plugins: { legend: { display: false } },
      scales: {
        x: { grid: { color: c.grid }, ticks: { color: c.text, font: { family: "Outfit" } } },
        y: { grid: { display: false }, ticks: { color: c.text, font: { family: "Outfit", size: 11 } } }
      }
    }
  });
}

// 4. Top Bowlers
function renderBowlersChart() {
  destroyChart("bowlers");
  const c = chartColors();
  const data = [...appData.top_bowlers].reverse();
  charts["bowlers"] = new Chart(document.getElementById("bowlersChart"), {
    type: "bar",
    data: {
      labels: data.map(d => d.name.split(" ").pop()),
      datasets: [{
        label: "Wickets",
        data: data.map(d => d.wickets),
        backgroundColor: "rgba(59,130,246,0.8)",
        borderColor: "#3b82f6",
        borderWidth: 1, borderRadius: 6
      }]
    },
    options: {
      indexAxis: "y",
      responsive: true, maintainAspectRatio: false,
      plugins: { legend: { display: false } },
      scales: {
        x: { grid: { color: c.grid }, ticks: { color: c.text, font: { family: "Outfit" } } },
        y: { grid: { display: false }, ticks: { color: c.text, font: { family: "Outfit", size: 11 } } }
      }
    }
  });
}

// 5. Toss Analysis
function renderTossChart() {
  destroyChart("toss");
  const c = chartColors();
  const data = appData.toss_analysis;
  const labels = data.map(d => `${d.toss_decision} (${Math.round(d.won_match*100/d.total)}% win)`);
  charts["toss"] = new Chart(document.getElementById("tossChart"), {
    type: "pie",
    data: {
      labels,
      datasets: [{
        data: data.map(d => d.total),
        backgroundColor: ["rgba(16,185,129,0.8)", "rgba(245,158,11,0.8)"],
        borderWidth: 2, borderColor: isDark() ? "#1e293b" : "#fff"
      }]
    },
    options: {
      responsive: true, maintainAspectRatio: false,
      plugins: { legend: { position: "bottom", labels: { color: c.text, font: { family: "Outfit" }, padding: 12 } } }
    }
  });
}

// 6. Player of the Match
function renderPomChart() {
  destroyChart("pom");
  const c = chartColors();
  const data = [...appData.pom_awards].slice(0, 8).reverse();
  charts["pom"] = new Chart(document.getElementById("pomChart"), {
    type: "bar",
    data: {
      labels: data.map(d => d.name.split(" ").pop()),
      datasets: [{
        label: "Awards",
        data: data.map(d => d.awards),
        backgroundColor: "rgba(245,158,11,0.8)",
        borderColor: "#f59e0b",
        borderWidth: 1, borderRadius: 6
      }]
    },
    options: {
      indexAxis: "y",
      responsive: true, maintainAspectRatio: false,
      plugins: { legend: { display: false } },
      scales: {
        x: { grid: { color: c.grid }, ticks: { color: c.text, font: { family: "Outfit" } } },
        y: { grid: { display: false }, ticks: { color: c.text, font: { family: "Outfit", size: 11 } } }
      }
    }
  });
}

// 7. City-wise
function renderCityChart() {
  destroyChart("city");
  const c = chartColors();
  const data = appData.city_matches;
  charts["city"] = new Chart(document.getElementById("cityChart"), {
    type: "bar",
    data: {
      labels: data.map(d => d.city),
      datasets: [{
        label: "Matches",
        data: data.map(d => d.matches),
        backgroundColor: "rgba(139,92,246,0.8)",
        borderColor: "#8b5cf6",
        borderWidth: 1, borderRadius: 6
      }]
    },
    options: {
      responsive: true, maintainAspectRatio: false,
      plugins: { legend: { display: false } },
      scales: {
        x: { grid: { display: false }, ticks: { color: c.text, font: { family: "Outfit", size: 10 }, maxRotation: 35 } },
        y: { grid: { color: c.grid }, ticks: { color: c.text, font: { family: "Outfit" } } }
      }
    }
  });
}

// ─── TABLES ──────────────────────────────────────────
function renderTables() {
  // Champions
  const champBody = document.getElementById("champions-body");
  appData.champions.forEach(row => {
    champBody.innerHTML += `
      <tr>
        <td><strong>${row.season}</strong></td>
        <td><span class="champion-badge">🏆 ${row.champion}</span></td>
      </tr>`;
  });

  // Top Batsmen
  const batBody = document.getElementById("batsmen-body");
  appData.top_batsmen.forEach((p, i) => {
    const rankClass = i === 0 ? "rank-1" : i === 1 ? "rank-2" : i === 2 ? "rank-3" : "rank-other";
    batBody.innerHTML += `
      <tr>
        <td><span class="rank-badge ${rankClass}">${i+1}</span></td>
        <td><strong>${p.name}</strong></td>
        <td><strong style="color:var(--accent)">${Number(p.total_runs).toLocaleString()}</strong></td>
        <td>${p.matches}</td>
        <td>${Number(p.fours).toLocaleString()}</td>
        <td>${Number(p.sixes).toLocaleString()}</td>
      </tr>`;
  });
}
