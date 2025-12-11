-- SALES DASHBOARD PROJECT - SQL ANALYSIS

-- 1. Master Data View (Joining 3 Tables for Power BI)
SELECT 
    s.Date, r.RegionName, p.ProductName, p.Category, 
    s.Quantity, p.UnitPrice, (s.Quantity * p.UnitPrice) as Total_Revenue
FROM sales s
JOIN regions r ON s.RegionID = r.RegionID
JOIN products p ON s.ProductID = p.ProductID;

-- 2. Regional Performance (Total Revenue by Region)
SELECT 
    r.RegionName, 
    SUM(s.Quantity * p.UnitPrice) as Revenue,
    COUNT(DISTINCT s.Date) as Transaction_Days
FROM sales s
JOIN regions r ON s.RegionID = r.RegionID
JOIN products p ON s.ProductID = p.ProductID
GROUP BY r.RegionName
ORDER BY Revenue DESC;

-- 3. Insight Validation (14% Drop in South Region)
WITH MonthlyRevenue AS (
    SELECT 
        MONTH(s.Date) as MonthNum,
        SUM(s.Quantity * p.UnitPrice) as Revenue
    FROM sales s
    JOIN regions r ON s.RegionID = r.RegionID
    JOIN products p ON s.ProductID = p.ProductID
    WHERE r.RegionName = 'South' 
      AND MONTH(s.Date) IN (10, 11)
    GROUP BY MONTH(s.Date)
)
SELECT 
    Oct.Revenue as Oct_Rev,
    Nov.Revenue as Nov_Rev,
    CONCAT(ROUND(((Nov.Revenue - Oct.Revenue) / Oct.Revenue * 100), 2), '%') as Change_Pct
FROM MonthlyRevenue Oct
JOIN MonthlyRevenue Nov ON Oct.MonthNum = 10 AND Nov.MonthNum = 11;