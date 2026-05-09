CREATE DATABASE hr_analytics;

use hr_analytics;

Select * From employees LIMIT 10;
Select count(*) From employees;
Select Sum(Attrition=0) AS Stayed_No,Sum(Attrition=1) AS Left_Yes From employees;

-- 1. Overall Attrition Rate
-- Insight:Gives company-wide attrition who left percentage (16–18%)
Select Count(*) AS total_employees, Sum(CASE When Attrition = 1 Then 1 Else 0 End) AS employees_left,  
Round(Sum(CASE When Attrition=1 Then 1 Else 0 End) * 100.0 / Count(*), 2) AS attrition_rate
From employees;


-- 2. Attrition rate by Department - which dept loses most talent?
-- Insight: Sales has the worst attrition at 20.6% - nearly 1 in 5 employees. R&D is healthiest at 13.8%. Focus retention efforts on Sales first.
Select Department,Count(*) AS total, Sum(CASE When Attrition = 1 Then 1 Else 0 End) AS left_count,
Round(Sum(CASE When Attrition=1 Then 1 Else 0 End)*100.0/count(*),2) AS attrition_rate
From employees
Group by Department
order by attrition_rate desc;

-- 3.Attrition rate by JobRole — which roles are highest risk?
-- Insight : Sales Representative role have a highest risk
Select JobRole,Count(*) AS total, Sum(CASE When Attrition = 1 Then 1 Else 0 End) AS left_count,
Round(Sum(CASE When Attrition=1 Then 1 Else 0 End)*100.0/Count(*),2) AS attrition_rate
From employees
Group by JobRole
Order by attrition_rate DESC;  

-- 4. Average salary of employees who left vs stayed
-- Insight: Employees who left earned ₹2,046/month less on average than those who stayed — a 30% gap. Salary is a major driver, not just satisfaction.
Select Attrition, Count(*) AS headcount,
Round(Avg(MonthlyIncome), 0) AS avg_monthly_income, 
Round(Min(MonthlyIncome), 0) AS min_income,
Round(Max(MonthlyIncome), 0) AS max_income From employees Group by Attrition;

-- 5. Attrition by salary band (<3K, 3K–6K, > 6K monthly)
-- Insight:Low earners (< ₹3K) churn at 29% vs just 6.8% for top earners. Recommend a targeted salary correction for the bottom band.
Select SalaryBand, COUNT(*) AS total, 
Round(Avg(CASE When Attrition=1 Then 100.0 Else 0 END),1) AS attrition_rate 
From employees Group by SalaryBand Order by attrition_rate DESC;

-- 6. Overtime workers: attrition rate vs non-overtime workers 
-- Insight: Overtime workers leave at 30.5% vs 10.4% for non-overtime — exactly 3x the rate. This is your single strongest finding. Lead with it.
select OverTime,Count(*) As Total ,
Sum(CASE When Attrition =1 Then 1 Else 0 End) AS Left_Count,
Round(Avg(CASE When Attrition=1 THEN 100.0 ELSE 0 END),1) AS Attrition_rate 
From employees Group by OverTime;

-- 7.Attrition by YearsAtCompany range (0–2, 2–5, 5–10, 10+)
-- Insight:29.8% of employees in their first 2 years leave. The danger window is Year 0-2. Recommendation: implement a 90-day structured onboarding program.
Select TenureBand,Count(*) AS Total,
Round(Avg(CASE When Attrition=1 Then 100.0 Else 0 End),1) AS attrition_rate
From employees Group by TenureBand Order by attrition_rate DESC;

-- 8. Average JobSatisfaction score for attrition=Yes vs No 
-- Insight:Every satisfaction is lower for employees who left. JobSatisfaction gap: 2.47 vs 2.78. Even small differences matter at scale.
Select Attrition,
Round(Avg(JobSatisfaction), 2) AS avg_job_satisfaction, 
Round(Avg(EnvironmentSatisfaction),2) AS avg_env_satisfaction, 
Round(Avg(WorkLifeBalance), 2) AS avg_wlb, 
Round(Avg(JobInvolvement), 2) AS avg_involvement 
From employees Group by Attrition;

-- 9. WorkLifeBalance distribution by attrition group
-- Insight:Employees with "Bad" WLB (score 1) leave at 31.3% — double the company average. These 80 employees are your highest-priority retention targets.
Select WorkLifeBalance, 
	CASE WorkLifeBalance 
    When 1 Then 'Bad' When 2 Then 'Good' When 3 Then 'Better' When 4 Then 'Best' 
    End AS wlb_label, Count(*) AS total,
Round(Avg(CASE When Attrition=1 Then 100.0 Else 0 End),1) AS attrition_pct 
From employees Group by WorkLifeBalance 
Order by WorkLifeBalance;

-- 10. Top 10 job roles with highest attrition + avg income
-- Insight:Sales Representative earn ₹2,626/month on average yet have 39.8% attrition — the clearest evidence that low pay is driving departures in this role.
Select JobRole, Count(*) AS total, 
Round(Avg(CASE When Attrition=1 THEN 100.0 ELSE 0 END),1) AS attrition_rate, 
Round(Avg(MonthlyIncome),0) AS avg_income 
From employees Group by JobRole Order  by attrition_rate DESC;

-- 11. Gender-based attrition: Male vs Female rates
-- Insight:Male attrition (17%) is slightly higher than female (14.8%). Income gap also exists. Both are worth flagging in the DEI section of your dashboard.
 Select Gender,Count(*) AS total, 
 Sum(CASE When Attrition=1 Then 1 Else 0 End) AS left_count, 
 Round(Avg(CASE When Attrition=1 Then 100.0 Else 0 End),1) AS attrition_rate, 
 Round(Avg(MonthlyIncome), 0) AS avg_income 
 From employees Group by Gender;
 
-- 12. Attrition by DistanceFromHome range (0–5 km, 5–20 km, 20+ km)
-- Insight:Employees living 15+ km away leave at 20% vs 13% for those nearby. Recommend remote/hybrid options for far-commute employees.
 SELECT 
	CASE 
	When DistanceFromHome <= 5 Then 'Near (0–5 km)' 
    When DistanceFromHome <= 15 Then 'Mid (6–15 km)' Else 'Far (15+ km)' 
    End AS distance_band, Count(*) AS total, 
Round(Avg(CASE When Attrition=1 Then 100.0 Else 0 End),1) AS attrition_rate 
From employees Group by distance_band 
Order by attrition_rate DESC;

-- 13. Training frequency vs attrition rate correlation analysis 
-- Insight:More training → lower attrition & No training → higher attrition risk
Select TrainingTimesLastYear, Count(*) AS total, 
Round(Avg(CASE When Attrition=1 Then 100.0 Else 0 End),1) AS attrition_rate 
From employees Group by TrainingTimesLastYear 
Order by TrainingTimesLastYear;

-- 14. Average salary hike for employees who stayed vs left 
-- Insight:Surprisingly,salary hike % is nearly same for both groups (15.2 vs 15.1).This means hike % alone does not effect people to left.
Select Attrition, 
Round(Avg(PercentSalaryHike), 1) AS avg_hike, 
Round(Min(PercentSalaryHike), 1) AS min_hike, 
Round(Max(PercentSalaryHike), 1) AS max_hike 
From employees Group by Attrition;

-- 15. Monthly cost of attrition estimate (count × avg replacement cost)
-- Insight:R&D attrition alone costs ₹6.65 Cr/year in replacement costs.
Select Department,
Sum(CASE When Attrition=1 Then 1 Else 0 End) AS employees_left, 
Sum(CASE When Attrition=1 Then 1 Else 0 End) * 500000 AS est_replacement_cost_INR, 
Round(Sum(CASE When Attrition=1 Then 1 Else 0 End) * 500000 / 12.0 , 0) AS monthly_cost_INR 
From employees Group by Department 
Order by est_replacement_cost_INR DESC;
  
 
