CREATE DATABASE Urban_Logistics;
USE Urban_Logistics;

SHOW TABLES;
SELECT COUNT(*)
FROM urban_logistics_python_analyzed;
-- Table Data Check
SELECT *
FROM urban_logistics_python_analyzed
LIMIT 10;
-- Column Names Check
DESCRIBE urban_logistics_python_analyzed;
-- Orders with Above-Average Delivery Cost
SELECT *
FROM urban_logistics_python_analyzed
WHERE Delivery_Cost_INR >
(
    SELECT AVG(Delivery_Cost_INR)
    FROM urban_logistics_python_analyzed
);


-- 2. Orders with Above-Average Delivery Time
SELECT *
FROM urban_logistics_python_analyzed
WHERE Actual_Delivery_Time_Min >
(
    SELECT AVG(Actual_Delivery_Time_Min)
    FROM urban_logistics_python_analyzed
);


-- 3. Orders with Above-Average Distance
SELECT *
FROM urban_logistics_python_analyzed
WHERE Distance_KM >
(
    SELECT AVG(Distance_KM)
    FROM urban_logistics_python_analyzed
);


-- 4. Area with Highest Average Delivery Time
SELECT Delivery_Area,
       AVG(Actual_Delivery_Time_Min) AS Avg_Time
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Area
ORDER BY Avg_Time DESC;

-- Delivery Partners Slower Than Overall Average
SELECT Delivery_Partner,
       AVG(Actual_Delivery_Time_Min) AS Avg_Time
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Partner
HAVING AVG(Actual_Delivery_Time_Min) >
(
    SELECT AVG(Actual_Delivery_Time_Min)
    FROM urban_logistics_python_analyzed
);

-- Orders from Areas Having More Than 120 Orders
SELECT *
FROM urban_logistics_python_analyzed
WHERE Delivery_Area IN
(
    SELECT Delivery_Area
    FROM urban_logistics_python_analyzed
    GROUP BY Delivery_Area
    HAVING COUNT(*) > 120
);
-- Highest Delivery Cost in Each Area
SELECT `ï»¿Order_ID`, Delivery_Area, Delivery_Cost_INR
FROM urban_logistics_python_analyzed AS A
WHERE Delivery_Cost_INR =
(
    SELECT MAX(B.Delivery_Cost_INR)
    FROM urban_logistics_python_analyzed AS B
    WHERE B.Delivery_Area = A.Delivery_Area
);
DESCRIBE urban_logistics_python_analyzed;

-- Orders Taking More Time Than Their Partner's Average
SELECT `ï»¿Order_ID`, Delivery_Partner,
       Actual_Delivery_Time_Min
FROM urban_logistics_python_analyzed AS A
WHERE Actual_Delivery_Time_Min >
(
    SELECT AVG(B.Actual_Delivery_Time_Min)
    FROM urban_logistics_python_analyzed AS B
    WHERE B.Delivery_Partner = A.Delivery_Partner
);
-- Window Functions – Query 1: ROW_NUMBER()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    ROW_NUMBER() OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
    ) AS Row_Num
FROM urban_logistics_python_analyzed;

-- Window Function 2: RANK()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    RANK() OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
    ) AS Cost_Rank
FROM urban_logistics_python_analyzed;

-- Window Function 3: DENSE_RANK()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    DENSE_RANK() OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
    ) AS Cost_Rank
FROM urban_logistics_python_analyzed;

-- Window Function 4: LAG()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    LAG(Delivery_Cost_INR) OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
    ) AS Previous_Cost
FROM urban_logistics_python_analyzed;

-- Window Function 5: LEAD()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    LEAD(Delivery_Cost_INR) OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
    ) AS Next_Cost
FROM urban_logistics_python_analyzed;

-- Window Function 6: SUM() OVER()
SELECT
    Delivery_Area,
    Delivery_Cost_INR,
    SUM(Delivery_Cost_INR) OVER (
        PARTITION BY Delivery_Area
    ) AS Area_Total_Cost
FROM urban_logistics_python_analyzed;
-- Window Function 7: AVG() OVER()
SELECT
    Delivery_Area,
    Delivery_Cost_INR,
    AVG(Delivery_Cost_INR) OVER (
        PARTITION BY Delivery_Area
    ) AS Area_Avg_Cost
FROM urban_logistics_python_analyzed;

-- Window Function 8: Running Total
SELECT
    `ï»¿Order_ID`,
    Order_Date,
    Delivery_Cost_INR,
    SUM(Delivery_Cost_INR) OVER (
        ORDER BY Order_Date
    ) AS Running_Total
FROM urban_logistics_python_analyzed;

-- Window Function 9: NTILE()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    NTILE(4) OVER (
        ORDER BY Delivery_Cost_INR DESC
    ) AS Cost_Group
FROM urban_logistics_python_analyzed;

-- Window Function 10: FIRST_VALUE()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    FIRST_VALUE(Delivery_Cost_INR) OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
    ) AS Highest_Area_Cost
FROM urban_logistics_python_analyzed;

-- Window Function 11: LAST_VALUE()
SELECT
    `ï»¿Order_ID`,
    Delivery_Area,
    Delivery_Cost_INR,
    LAST_VALUE(Delivery_Cost_INR) OVER (
        PARTITION BY Delivery_Area
        ORDER BY Delivery_Cost_INR DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS Lowest_Area_Cost
FROM urban_logistics_python_analyzed;

-- CASE WHEN – Query 1 (Delivery Performance)
SELECT
    `ï»¿Order_ID`,
    Actual_Delivery_Time_Min,
    Expected_Time_Min,
    CASE
        WHEN Actual_Delivery_Time_Min <= Expected_Time_Min
            THEN 'On Time'
        ELSE 'Delayed'
    END AS Delivery_Performance
FROM urban_logistics_python_analyzed;

-- CASE WHEN – Query 2: Delay Category
SELECT
    `ï»¿Order_ID`,
    Delay_Min,
    CASE
        WHEN Delay_Min <= 0 THEN 'On Time'
        WHEN Delay_Min <= 15 THEN 'Low Delay'
        WHEN Delay_Min <= 30 THEN 'Medium Delay'
        ELSE 'High Delay'
    END AS Delay_Category
FROM urban_logistics_python_analyzed;

-- Query 3: Delivery Cost Category
SELECT
    `ï»¿Order_ID`,
    Delivery_Cost_INR,
    CASE
        WHEN Delivery_Cost_INR < 70 THEN 'Low Cost'
        WHEN Delivery_Cost_INR <= 120 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS Cost_Category
FROM urban_logistics_python_analyzed;
-- CASE WHEN – Query 3: Delivery Cost Category
SELECT
    `ï»¿Order_ID`,
    Delivery_Cost_INR,
    CASE
        WHEN Delivery_Cost_INR < 70 THEN 'Low Cost'
        WHEN Delivery_Cost_INR <= 120 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS Cost_Category
FROM urban_logistics_python_analyzed;

-- CASE WHEN – Query 4: Distance Category
SELECT
    `ï»¿Order_ID`,
    Distance_KM,
    CASE
        WHEN Distance_KM < 5 THEN 'Short Distance'
        WHEN Distance_KM <= 15 THEN 'Medium Distance'
        ELSE 'Long Distance'
    END AS Distance_Category
FROM urban_logistics_python_analyzed;

-- Next: Date Functions – Query 1
SELECT
    Order_Date,
    YEAR(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Order_Year
FROM urban_logistics_python_analyzed;

-- Date Functions – Query 2: Extract Month
SELECT
    Order_Date,
    MONTH(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Order_Month
FROM urban_logistics_python_analyzed;

-- Date Functions – Query 3: Month Name
SELECT
    Order_Date,
    MONTHNAME(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Month_Name
FROM urban_logistics_python_analyzed;

-- Date Functions – Query 4: Day Name
SELECT
    Order_Date,
    DAYNAME(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Day_Name
FROM urban_logistics_python_analyzed;
-- Query 5: Day of Month
SELECT
    Order_Date,
    DAY(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Day_Number
FROM urban_logistics_python_analyzed;
-- Query 6: Quarter
SELECT
    Order_Date,
    QUARTER(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Order_Quarter
FROM urban_logistics_python_analyzed;
-- Query 7: Week Number
SELECT
    Order_Date,
    WEEK(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Week_Number
FROM urban_logistics_python_analyzed;
-- Query 8: Date Difference
SELECT
    DATEDIFF(
        MAX(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')),
        MIN(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s'))
    ) AS Total_Days
FROM urban_logistics_python_analyzed;
-- Query 9: Month-wise Orders
SELECT
    MONTH(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s')) AS Order_Month,
    COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed
GROUP BY Order_Month
ORDER BY Order_Month;
-- Query 10: Year-Month-wise Orders
SELECT
    DATE_FORMAT(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s'), '%Y-%m') AS `Year_Month`,
    COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed
GROUP BY 1
ORDER BY 1;


-- 1. Traffic-wise Average Delivery Time
SELECT Traffic_Level,
       AVG(Actual_Delivery_Time_Min) AS Avg_Delivery_Time
FROM urban_logistics_python_analyzed
GROUP BY Traffic_Level
ORDER BY Avg_Delivery_Time DESC;


-- 2. Partner-wise Average Delivery Time
SELECT Delivery_Partner,
       AVG(Actual_Delivery_Time_Min) AS Avg_Time
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Partner
ORDER BY Avg_Time DESC;


-- 3. Area-wise Total Orders
SELECT Delivery_Area,
       COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Area
ORDER BY Total_Orders DESC;


-- 4. Area-wise Average Delivery Cost
SELECT Delivery_Area,
       ROUND(AVG(Delivery_Cost_INR), 2) AS Avg_Cost
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Area
ORDER BY Avg_Cost DESC;


-- 5. Delivery Status Count
SELECT Delivery_Status,
       COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Status;


-- 6. Late Delivery Percentage
SELECT
    ROUND(
        SUM(CASE WHEN Delay_Min > 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Late_Delivery_Percentage
FROM urban_logistics_python_analyzed;


-- 7. Average Delay by Area
SELECT Delivery_Area,
       ROUND(AVG(CASE WHEN Delay_Min > 0 THEN Delay_Min END), 2) AS Avg_Delay
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Area
ORDER BY Avg_Delay DESC;


-- 8. Partner-wise Total Delivery Cost
SELECT Delivery_Partner,
       ROUND(SUM(Delivery_Cost_INR), 2) AS Total_Cost
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Partner
ORDER BY Total_Cost DESC;


-- 9. Distance-wise Average Delivery Time
SELECT
    CASE
        WHEN Distance_KM < 5 THEN 'Short'
        WHEN Distance_KM <= 15 THEN 'Medium'
        ELSE 'Long'
    END AS Distance_Category,
    ROUND(AVG(Actual_Delivery_Time_Min), 2) AS Avg_Time
FROM urban_logistics_python_analyzed
GROUP BY Distance_Category;


-- 10. Traffic-wise Late Deliveries
SELECT Traffic_Level,
       COUNT(*) AS Total_Orders,
       SUM(CASE WHEN Delay_Min > 0 THEN 1 ELSE 0 END) AS Late_Orders
FROM urban_logistics_python_analyzed
GROUP BY Traffic_Level;


-- 11. Monthly Delivery Cost
SELECT
    DATE_FORMAT(STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s'), '%Y-%m') AS `Year_Month`,
    ROUND(SUM(Delivery_Cost_INR), 2) AS Total_Cost
FROM urban_logistics_python_analyzed
GROUP BY 1
ORDER BY 1;


-- 12. Failed Delivery by Area
SELECT Delivery_Area,
       COUNT(*) AS Failed_Orders
FROM urban_logistics_python_analyzed
WHERE Delivery_Status = 'Failed'
GROUP BY Delivery_Area
ORDER BY Failed_Orders DESC;