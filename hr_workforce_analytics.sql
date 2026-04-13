-- ============================================================
-- HR WORKFORCE ANALYTICS — SQL Project
-- Dataset: IBM HR Attrition | 1,470 employees
-- Author: Rehan Ali Haider
-- ============================================================


-- ============================================================
-- SECTION: BASIC QUERIES
-- ============================================================

-- 1 Total employees
SELECT COUNT(*) AS total_employees
FROM hr_attrition;

-- 2 Total employees by department
SELECT Department,
    COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY Department
ORDER BY total_employees DESC;

-- 3 Gender breakdown
SELECT Gender,
    COUNT(*) AS total_employees,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_attrition), 2) AS percentage
FROM hr_attrition
GROUP BY Gender;

-- 4 Employees who left vs stayed
SELECT Attrition,
    COUNT(*) AS total_employees,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_attrition), 2) AS percentage
FROM hr_attrition
GROUP BY Attrition;

-- 5 All unique job roles
SELECT DISTINCT JobRole
FROM hr_attrition
ORDER BY JobRole;

-- 6 Employees who work overtime
SELECT OverTime,
    COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY OverTime;

-- 7 Top 10 highest paid employees
SELECT TOP 10
    EmployeeNumber,
    JobRole,
    Department,
    MonthlyIncome,
    YearsAtCompany
FROM hr_attrition
ORDER BY MonthlyIncome DESC;


-- ============================================================
-- SECTION: ATTRITION ANALYSIS
-- ============================================================

-- 1 Attrition rate overall
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition;

-- 2 Attrition rate by department
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- 3 Attrition rate by job role
SELECT
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY JobRole
ORDER BY attrition_rate_pct DESC;

-- 4 Attrition by gender
SELECT
    Gender,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY Gender
ORDER BY attrition_rate_pct DESC;

-- 5 Attrition by overtime
SELECT
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY OverTime
ORDER BY attrition_rate_pct DESC;

-- 6 Attrition by marital status
SELECT
    MaritalStatus,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY MaritalStatus
ORDER BY attrition_rate_pct DESC;

-- 7 Attrition by business travel
SELECT
    BusinessTravel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY BusinessTravel
ORDER BY attrition_rate_pct DESC;


-- ============================================================
-- SECTION: SALARY ANALYSIS
-- ============================================================

-- 1 Average salary by department
SELECT
    Department,
    ROUND(AVG(MonthlyIncome), 2) AS avg_salary,
    MIN(MonthlyIncome)           AS min_salary,
    MAX(MonthlyIncome)           AS max_salary
FROM hr_attrition
GROUP BY Department
ORDER BY avg_salary DESC;

-- 2 Average salary by job role
SELECT
    JobRole,
    ROUND(AVG(MonthlyIncome), 2) AS avg_salary,
    COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY JobRole
ORDER BY avg_salary DESC;

-- 3 Salary vs attrition — do lower paid employees leave more?
SELECT
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS avg_salary,
    ROUND(MIN(MonthlyIncome), 2) AS min_salary,
    ROUND(MAX(MonthlyIncome), 2) AS max_salary
FROM hr_attrition
GROUP BY Attrition;

-- 4 Salary by job level
SELECT
    JobLevel,
    ROUND(AVG(MonthlyIncome), 2) AS avg_salary,
    COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY JobLevel
ORDER BY JobLevel;

-- 5 Average salary hike by performance rating
SELECT
    PerformanceRating,
    ROUND(AVG(PercentSalaryHike), 2) AS avg_salary_hike_pct,
    COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY PerformanceRating
ORDER BY PerformanceRating DESC;


-- ============================================================
-- SECTION: TENURE & EXPERIENCE ANALYSIS
-- ============================================================

-- 1 Average tenure by department
SELECT
    Department,
    ROUND(AVG(YearsAtCompany), 2)        AS avg_years_at_company,
    ROUND(AVG(TotalWorkingYears), 2)     AS avg_total_experience,
    ROUND(AVG(YearsSinceLastPromotion), 2) AS avg_years_since_promotion
FROM hr_attrition
GROUP BY Department
ORDER BY avg_years_at_company DESC;

-- 2 Tenure distribution — how long do employees stay?
SELECT
    CASE
        WHEN YearsAtCompany <= 2  THEN '0-2 Years'
        WHEN YearsAtCompany <= 5  THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        WHEN YearsAtCompany <= 20 THEN '11-20 Years'
        ELSE '20+ Years'
    END AS tenure_band,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY
    CASE
        WHEN YearsAtCompany <= 2  THEN '0-2 Years'
        WHEN YearsAtCompany <= 5  THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        WHEN YearsAtCompany <= 20 THEN '11-20 Years'
        ELSE '20+ Years'
    END
ORDER BY attrition_rate_pct DESC;

-- 3 Employees not promoted in 5+ years
SELECT
    Department,
    JobRole,
    COUNT(*) AS employees_not_promoted
FROM hr_attrition
WHERE YearsSinceLastPromotion >= 5
GROUP BY Department, JobRole
ORDER BY employees_not_promoted DESC;

-- 4 Age distribution
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age <= 34 THEN '25-34'
        WHEN Age <= 44 THEN '35-44'
        WHEN Age <= 54 THEN '45-54'
        ELSE '55+'
    END AS age_band,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age <= 34 THEN '25-34'
        WHEN Age <= 44 THEN '35-44'
        WHEN Age <= 54 THEN '45-54'
        ELSE '55+'
    END
ORDER BY attrition_rate_pct DESC;


-- ============================================================
-- SECTION: SUBQUERIES & CTEs
-- ============================================================

-- 1 Employees earning below department average salary
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    Attrition
FROM hr_attrition e
WHERE MonthlyIncome < (
    SELECT AVG(MonthlyIncome)
    FROM hr_attrition
    WHERE Department = e.Department
)
ORDER BY Department, MonthlyIncome ASC;

-- 2 CTE — Attrition risk profile by department
WITH DeptStats AS (
    SELECT
        Department,
        COUNT(*) AS total_employees,
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
        ROUND(AVG(CAST(MonthlyIncome AS FLOAT)), 2) AS avg_salary,
        ROUND(AVG(CAST(JobSatisfaction AS FLOAT)), 2) AS avg_job_satisfaction,
        ROUND(AVG(CAST(WorkLifeBalance AS FLOAT)), 2) AS avg_work_life_balance,
        ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
    FROM hr_attrition
    GROUP BY Department
)
SELECT *
FROM DeptStats
ORDER BY attrition_rate_pct DESC;

-- 3 CTE — High risk employees (overtime + low satisfaction + low salary)
WITH RiskEmployees AS (
    SELECT
        EmployeeNumber,
        Department,
        JobRole,
        MonthlyIncome,
        JobSatisfaction,
        WorkLifeBalance,
        OverTime,
        Attrition,
        CASE
            WHEN OverTime = 'Yes' AND JobSatisfaction <= 2 AND MonthlyIncome < 5000 THEN 'High Risk'
            WHEN OverTime = 'Yes' AND JobSatisfaction <= 2 THEN 'Medium Risk'
            ELSE 'Low Risk'
        END AS risk_level
    FROM hr_attrition
)
SELECT risk_level,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS actually_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM RiskEmployees
GROUP BY risk_level
ORDER BY attrition_rate_pct DESC;


-- ============================================================
-- SECTION: WINDOW FUNCTIONS
-- ============================================================

-- 1 RANK employees by salary within each department
SELECT
    Department,
    JobRole,
    EmployeeNumber,
    MonthlyIncome,
    RANK() OVER (PARTITION BY Department ORDER BY MonthlyIncome DESC) AS salary_rank
FROM hr_attrition
ORDER BY Department, salary_rank;

-- 2 ROW_NUMBER — rank all employees by total working years
SELECT
    ROW_NUMBER() OVER (ORDER BY TotalWorkingYears DESC) AS experience_rank,
    EmployeeNumber,
    JobRole,
    Department,
    TotalWorkingYears,
    MonthlyIncome
FROM hr_attrition
ORDER BY experience_rank;

-- 3 NTILE(4) — divide employees into salary quartiles
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    Attrition,
    NTILE(4) OVER (ORDER BY MonthlyIncome DESC) AS salary_quartile
FROM hr_attrition
ORDER BY salary_quartile, MonthlyIncome DESC;

-- 4 Attrition rate per salary quartile
WITH SalaryQuartiles AS (
    SELECT
        Attrition,
        MonthlyIncome,
        NTILE(4) OVER (ORDER BY MonthlyIncome DESC) AS salary_quartile
    FROM hr_attrition
)
SELECT
    salary_quartile,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM SalaryQuartiles
GROUP BY salary_quartile
ORDER BY salary_quartile;

-- 5 Running total of employees by department
SELECT
    Department,
    JobRole,
    COUNT(*) AS role_count,
    SUM(COUNT(*)) OVER (PARTITION BY Department ORDER BY COUNT(*) DESC) AS running_total
FROM hr_attrition
GROUP BY Department, JobRole
ORDER BY Department, role_count DESC;


-- ============================================================
-- SECTION: BUSINESS INSIGHTS
-- ============================================================

-- Insight 1: Overall attrition rate
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition;

-- Insight 2: Overtime is the #1 attrition driver
SELECT OverTime,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY OverTime;

-- Insight 3: New employees (0-2 years) leave the most
SELECT
    CASE
        WHEN YearsAtCompany <= 2  THEN '0-2 Years'
        WHEN YearsAtCompany <= 5  THEN '3-5 Years'
        ELSE '5+ Years'
    END AS tenure_band,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY
    CASE
        WHEN YearsAtCompany <= 2  THEN '0-2 Years'
        WHEN YearsAtCompany <= 5  THEN '3-5 Years'
        ELSE '5+ Years'
    END
ORDER BY attrition_rate_pct DESC;

-- Insight 4: Lower salary = higher attrition
SELECT
    NTILE(4) OVER (ORDER BY MonthlyIncome) AS salary_quartile,
    MonthlyIncome
INTO #temp_quartiles
FROM hr_attrition;

SELECT
    t.salary_quartile,
    ROUND(AVG(CAST(h.MonthlyIncome AS FLOAT)), 2) AS avg_salary,
    ROUND(SUM(CASE WHEN h.Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition h
JOIN #temp_quartiles t ON h.MonthlyIncome = t.MonthlyIncome
GROUP BY t.salary_quartile
ORDER BY t.salary_quartile;

DROP TABLE #temp_quartiles;

-- Insight 5: Sales department has highest attrition
SELECT Department,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition
GROUP BY Department
ORDER BY attrition_rate_pct DESC;