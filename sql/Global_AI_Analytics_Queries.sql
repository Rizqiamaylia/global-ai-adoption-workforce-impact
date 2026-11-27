-- =====================================================
-- GLOBAL AI ADOPTION & WORKFORCE IMPACT ANALYTICS
-- SQL ANALYSIS QUERIES
-- =====================================================


-- 1. GLOBAL AI ADOPTION TREND (2017–2025)

SELECT
    Year,
    CAST(REPLACE(AI_Adoption_Numeric, ',', '.') AS REAL) * 100
        AS AI_Adoption_Percentage,
    CAST(REPLACE(GenAI_Adoption_Numeric, ',', '.') AS REAL) * 100
        AS GenAI_Adoption_Percentage
FROM tbl_Org_Adoption
ORDER BY
    CASE
        WHEN Year GLOB '[0-9]*' THEN CAST(Year AS INTEGER)
        WHEN Year = 'Early 2024' THEN 2024
        WHEN Year = 'Late 2024' THEN 2024
        ELSE 9999
    END,
    Year;


-- 2. AI ADOPTION BY BUSINESS FUNCTION (2025)

SELECT
    Business_Function,
    CAST(REPLACE(Adoption_2025_Numeric, ',', '.') AS REAL) * 100
        AS Adoption_2025_Percentage
FROM tbl_Business_Function
WHERE Adoption_2025_Numeric IS NOT NULL
ORDER BY Adoption_2025_Percentage DESC;


-- 3. AI ADOPTION BY INDUSTRY (2025)

SELECT
    Industry_Sector,
    CAST(REPLACE(Adoption_2025, '%', '') AS REAL)
        AS Adoption_2025_Percentage
FROM tbl_Adoption_Industry
WHERE Adoption_2025 IS NOT NULL
ORDER BY Adoption_2025_Percentage DESC;


-- 4. AI INVESTMENT BY COUNTRY / REGION (2024)

SELECT
    Country_Region,
    CAST(REPLACE(Year_2024_USD_B, ',', '.') AS REAL)
        AS Investment_2024_USD_B,
    Entity_Type
FROM tbl_Investment_Country
WHERE Year_2024_USD_B IS NOT NULL
ORDER BY Investment_2024_USD_B DESC;


-- 5. PUBLIC SENTIMENT TOWARD AI (2024)

SELECT
    Country,
    AI_Beneficial_Rate_2024,
    Job_Change_Expectation_5Y,
    Job_Replacement_Fear_5Y
FROM tbl_Public_Sentiment
WHERE AI_Beneficial_Rate_2024 IS NOT NULL
  AND AI_Beneficial_Rate_2024 NOT IN ('N/A', '')
ORDER BY
    CAST(REPLACE(AI_Beneficial_Rate_2024, '%', '') AS REAL) DESC;


-- 6. GLOBAL AI TOOL USERS (2021–2025)

SELECT
    Period_Date,
    Value_Numeric,
    Unit,
    Verified_Source
FROM tbl_AI_Tool_Users
WHERE AI_Tool = 'All AI Tools (global est.)'
ORDER BY CAST(Period_Date AS INTEGER);


-- 7. CHATGPT GROWTH METRICS

SELECT
    Period_Date,
    Metric_Type,
    Value_Numeric,
    Unit,
    Verified_Source
FROM tbl_AI_Tool_Users
WHERE AI_Tool = 'ChatGPT (OpenAI)'
ORDER BY Period_Date;

-- 8. KEY KPI SUMMARY
SELECT *
FROM tbl_Key_KPIs;

-- =====================================================
-- END OF ANALYSIS QUERIES
-- =====================================================