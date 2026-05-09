# HR Analytics:Workforce Attrition Intelligence System
---

## Problem Statement

A mid-sized IT company is experiencing 16.1% annual attrition — costing an estimated **Rs 11.85 Crore per year** in replacement and lost productivity costs. HR has 2 years of employee data but no analytical system to identify at-risk employees, understand root causes, or quantify the ROI of retention interventions. This project builds that system end-to-end.

---

## Project Overview

End-to-end HR Analytics system covering the full data analyst workflow:

- SQL (15+ analytical queries) for structured business exploration
- Python (Pandas, NumPy, Matplotlib, Seaborn, SciPy, scikit-learn) for EDA, statistical testing, and risk scoring
- Power BI (3-page executive dashboard, 15 DAX measures, drill-through, slicers) for decision-support
- ROI-backed retention recommendations projecting Rs 2.86 Crore annual saving

---

## Dataset

- **Source**: IBM HR Analytics Employee Attrition Dataset (Kaggle / UCI ML Repository)
- **Size**: 1,470 employees x 35 features
- **Target**: Attrition (Yes/No) — 16.1% positive rate
---

## Key Findings

- **OverTime** is the strongest single predictor: 30.5% attrition for OT workers vs 10.4% non-OT — **3x difference** (chi2=55.4, p<0.001)
- **Salary gap**: Employees who left earned Rs 3,220/month less than those who stayed — a **50% income gap**
- **Danger window**: 31.8% of employees in their first 2 years leave — the most critical tenure segment
- **Sales Representative** role has the highest attrition at 39.8% — nearly 1 in 2 leave annually
- **Low-engagement employees** churn at 33.8% vs 9.1% for high-engagement — 3.7x difference
- **Risk model**: 178 High-Risk employees identified (40.4% actual attrition) — **5.9x separation ratio**
- **Gender** is NOT a significant driver (p=0.19) — interventions should not be gender-targeted

---

## Tools & Technologies

| Layer | Tool | Purpose |
|---|---|---|
| Language | Python 3.x | Core analysis language |
| Data | Pandas, NumPy | Cleaning, transformation, feature engineering |
| Visualisation | Matplotlib, Seaborn | 15+ EDA charts, Pareto, KDE, heatmap |
| Statistics | SciPy (stats) | Chi-squared tests, p-value validation |
| Risk Scoring | scikit-learn | MinMaxScaler for risk normalization |
| Database | MySQL | 15 structured analytical SQL queries |
| Dashboard | Power BI Desktop | 3-page dashboard, 15 DAX measures |
| Environment | Jupyter Notebook | Cell-by-cell analysis workflow |

---

## Project Structure

```bash
hr-attrition-analytics/
|
|-- data/
|   |-- raw/                     <- Original IBM HR dataset CSV
|   `-- cleaned/                 <- hr_cleaned.csv (Phase 2 output)
|
|-- notebooks/
|   |-- Hr_Analystics.ipynb
|
|-- sql/
|   `-- SQL_HRQueries.sql        <- All 15 queries in one file
|
|-- outputs/
|   |-- charts/                  <-  PNG charts
|   |-- employee_risk_scores.csv <- Risk model output
|   |-- headcount_forecast.csv   <- 12-month forecast
|   `-- engagement_scores.csv    <- EngagementScore feature
|
|-- powerbi/
|   `-- HR_Analytics_Dashboard.pbix <- 3-page Power BI file
|
|-- HR Analyst_Report.pdf
|   
|
`-- README.md
```

---

## How to Run

```bash
# 1. Clone the repository
git clone https://github.com/lalithkk/hr-attrition-analytics

cd hr-attrition-analytics

# 2. Install Python dependencies
pip install pandas numpy matplotlib seaborn scipy scikit-learn jupyter

# 3. Run notebooks in order
jupyter notebook notebooks/01_data_inspection.ipynb

# Continue: 02 -> 03 -> 04 -> 05 -> 06

# 4. For SQL analysis
# Import data/cleaned/hr_cleaned.csv into MySQL
# Run sql/SQL_HRQueries.sql

# 5. Open dashboard
# Open powerbi/HR_Analytics_Dashboard.pbix in Power BI Desktop
```

---

## Business Recommendations (Summary)

| # | Intervention | Finding | Employees | Est. Annual Saving |
|---|---|---|---|---|
| 1 | Cap overtime to <10 hrs/week | OT rate: 30.5% (3x avg) | 127 employees | Rs 63.5 L |
| 2 | Salary correction — <Rs3K band | Low band rate: 29.2% | 383 employees | Rs 56.0 L |
| 3 | 90-day structured onboarding | Year 1-2 rate: 31.8% | 377 employees | Rs 60.0 L |
| 4 | Quarterly engagement surveys | Disengaged att.: 33.8% | 60 employees | Rs 30.0 L |
| 5 | Sales Rep salary + career path | Sales Rep rate: 39.8% | 83 employees | Rs 49.8 L |
| 6 | Hybrid WFH for frequent travelers | Travel rate: 24.9% | 89 employees | Rs 26.7 L |
| TOTAL | — | — | — | Rs 2.86 Crore (24.1% cost reduction) |

---

## Dashboard Preview

| Page | Title | 
|---|---|
| Page 1 | Executive Summary 
| Page 2 | Satisfaction & Retention Plan
| Page 3 | Risk Segmentation & Forecast  
<img width="1494" height="880" alt="image" src="https://github.com/user-attachments/assets/154baf39-14fc-45cd-8abd-332ab0a5516e" />

---

## Author

**Kaicharla Lalith Kumar**  
Data Analyst | SQL | Power BI | Python | Excel


Email: kaicharlalalithkumar@gmail.com  
LinkedIn: https://www.linkedin.com/in/kaicharlalalithkumar/  
Portfolio : https://lalithkumarportfolio.netlify.app/
