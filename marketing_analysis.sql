-- Paid Search Marketing Analytics | SQLite
-- Source: marketing_data (import the prepared marketing_data.csv first).
-- Revenue less ad spend excludes other business costs.
-- Run each numbered query separately.

-- 1. Overall campaign performance
SELECT
    SUM(Cost) AS Total_Cost,
    SUM(Revenue) AS Total_Revenue,
    SUM(Revenue) - SUM(Cost) AS Net_Revenue,
    ROUND(1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0), 3) AS ROAS,
    SUM(Conversions) AS Total_Conversions,
    ROUND(1.0 * SUM(Cost) / NULLIF(SUM(Conversions), 0), 2) AS CPA,
    ROUND(1.0 * SUM(Cost) / NULLIF(SUM(Clicks), 0), 2) AS CPC,
    ROUND(100.0 * SUM(Conversions) / NULLIF(SUM(Clicks), 0), 2) AS CVR,
    ROUND(1.0 * SUM(Revenue) / NULLIF(SUM(Conversions), 0), 2) AS RPC
FROM marketing_data;

-- 2. Monthly performance (ranked by ROAS)
SELECT
    Month,
    SUM(Cost) AS Total_Cost,
    SUM(Revenue) AS Total_Revenue,
    SUM(Revenue) - SUM(Cost) AS Net_Revenue,
    ROUND(1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0), 3) AS ROAS,
    SUM(Conversions) AS Total_Conversions,
    ROUND(1.0 * SUM(Cost) / NULLIF(SUM(Conversions), 0), 2) AS CPA,
    ROUND(1.0 * SUM(Cost) / NULLIF(SUM(Clicks), 0), 2) AS CPC,
    ROUND(100.0 * SUM(Conversions) / NULLIF(SUM(Clicks), 0), 2) AS CVR,
    ROUND(1.0 * SUM(Revenue) / NULLIF(SUM(Conversions), 0), 2) AS RPC
FROM marketing_data
GROUP BY Month
ORDER BY 1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0) DESC;

-- 3. Five ad groups with the largest negative revenue less ad spend
SELECT "Ad Group", SUM(Cost) AS Total_Cost,
    SUM(Revenue) AS Total_Revenue,
    SUM(Revenue) - SUM(Cost) AS Net_Revenue,
    ROUND(1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0), 3) AS ROAS
FROM marketing_data
GROUP BY "Ad Group"
ORDER BY Net_Revenue ASC
LIMIT 5;

-- 4. Five ad groups with the highest historical ROAS
SELECT "Ad Group", SUM(Cost) AS Total_Cost,
    SUM(Revenue) AS Total_Revenue,
    ROUND(1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0), 3) AS ROAS
FROM marketing_data
GROUP BY "Ad Group"
ORDER BY 1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0) DESC
LIMIT 5;

-- 5. Performance classification (0.8 is an illustrative project threshold)
WITH Campaign_Performance AS (
    SELECT "Ad Group", SUM(Cost) AS Total_Cost,
        SUM(Revenue) AS Total_Revenue,
        SUM(Revenue) - SUM(Cost) AS Net_Revenue,
        1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0) AS ROAS
    FROM marketing_data
    GROUP BY "Ad Group"
)
SELECT *,
    CASE
        WHEN ROAS IS NULL THEN 'Undefined ROAS'
        WHEN ROAS >= 1 THEN 'Break-even or Above'
        WHEN ROAS >= 0.8 THEN 'Moderate Loss'
        ELSE 'High Loss'
    END AS Performance_Category,
    ROUND((1 - ROAS) * 100, 2) AS Loss_Percentage
FROM Campaign_Performance
ORDER BY ROAS DESC;

-- 6. Budget allocation and relative efficiency (gap in percentage points)
WITH Campaign_Performance AS (
    SELECT "Ad Group", SUM(Cost) AS Total_Cost,
        SUM(Revenue) AS Total_Revenue,
        SUM(Revenue) - SUM(Cost) AS Net_Revenue,
        1.0 * SUM(Revenue) / NULLIF(SUM(Cost), 0) AS ROAS
    FROM marketing_data
    GROUP BY "Ad Group"
),
Budget_Analysis AS (
    SELECT *,
        100.0 * Total_Cost / NULLIF(SUM(Total_Cost) OVER (), 0) AS Budget_Share,
        100.0 * Total_Revenue / NULLIF(SUM(Total_Revenue) OVER (), 0) AS Revenue_Share
    FROM Campaign_Performance
)
SELECT "Ad Group", Total_Cost, Total_Revenue, Net_Revenue,
    ROUND(ROAS, 3) AS ROAS,
    ROUND(Budget_Share, 2) AS Budget_Share,
    ROUND(Revenue_Share, 2) AS Revenue_Share,
    ROUND(Revenue_Share - Budget_Share, 2) AS Efficiency_Gap
FROM Budget_Analysis
ORDER BY Revenue_Share - Budget_Share DESC;

-- 7. Count ad groups covering ad spend with more than $1,000 in historical spend.
-- Threshold is an illustrative screening rule, not proof of statistical reliability.
WITH Campaign_Performance AS (
    SELECT "Ad Group", SUM(Cost) AS Total_Cost,
        SUM(Revenue) AS Total_Revenue
    FROM marketing_data
    GROUP BY "Ad Group"
)
SELECT COUNT(*) AS Matching_Groups
FROM Campaign_Performance
WHERE Total_Revenue > Total_Cost AND Total_Cost > 1000;
