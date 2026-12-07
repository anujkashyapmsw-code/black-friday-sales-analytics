USE black_friday_db;

-- ============================================================================
-- 1. EXECUTIVE KPI SUMMARY
-- ============================================================================
SELECT 
    COUNT(*) AS Total_Transactions,
    COUNT(DISTINCT User_ID) AS Unique_Customers,
    COUNT(DISTINCT Product_ID) AS Unique_Products,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Purchase_Value,
    MIN(Purchase) AS Min_Purchase,
    MAX(Purchase) AS Max_Purchase
FROM black_friday_data;

-- ============================================================================
-- 2. REVENUE & SPEND BY GENDER
-- ============================================================================
SELECT 
    Gender,
    COUNT(DISTINCT User_ID) AS Unique_Customers,
    COUNT(*) AS Total_Transactions,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Spend_Per_Transaction,
    ROUND(SUM(Purchase) * 100.0 / (SELECT SUM(Purchase) FROM black_friday_data), 2) AS Revenue_Share_Pct
FROM black_friday_data
GROUP BY Gender
ORDER BY Total_Revenue DESC;

-- ============================================================================
-- 3. REVENUE & CUSTOMER DISTRIBUTION BY AGE GROUP
-- ============================================================================
SELECT 
    Age,
    COUNT(DISTINCT User_ID) AS Unique_Customers,
    COUNT(*) AS Total_Transactions,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Spend,
    ROUND(SUM(Purchase) * 100.0 / (SELECT SUM(Purchase) FROM black_friday_data), 2) AS Revenue_Share_Pct
FROM black_friday_data
GROUP BY Age
ORDER BY Total_Revenue DESC;

-- ============================================================================
-- 4. CITY CATEGORY PERFORMANCE
-- ============================================================================
SELECT 
    City_Category,
    COUNT(DISTINCT User_ID) AS Unique_Customers,
    COUNT(*) AS Total_Transactions,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Spend,
    ROUND(SUM(Purchase) * 100.0 / (SELECT SUM(Purchase) FROM black_friday_data), 2) AS Revenue_Share_Pct
FROM black_friday_data
GROUP BY City_Category
ORDER BY Total_Revenue DESC;

-- ============================================================================
-- 5. MARITAL STATUS SPENDING COMPARISON
-- ============================================================================
SELECT 
    CASE WHEN Marital_Status = 1 THEN 'Married' ELSE 'Single' END AS Marital_Group,
    COUNT(DISTINCT User_ID) AS Unique_Customers,
    COUNT(*) AS Total_Transactions,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Spend
FROM black_friday_data
GROUP BY Marital_Status
ORDER BY Total_Revenue DESC;

-- ============================================================================
-- 6. TOP 10 OCCUPATIONS BY TOTAL REVENUE
-- ============================================================================
SELECT 
    Occupation,
    COUNT(DISTINCT User_ID) AS Unique_Customers,
    COUNT(*) AS Total_Transactions,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Spend
FROM black_friday_data
GROUP BY Occupation
ORDER BY Total_Revenue DESC
LIMIT 10;

-- ============================================================================
-- 7. TOP 10 PRIMARY PRODUCT CATEGORIES BY REVENUE
-- ============================================================================
SELECT 
    Product_Category_1,
    COUNT(*) AS Units_Sold,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Price,
    ROUND(SUM(Purchase) * 100.0 / (SELECT SUM(Purchase) FROM black_friday_data), 2) AS Revenue_Share_Pct
FROM black_friday_data
GROUP BY Product_Category_1
ORDER BY Total_Revenue DESC
LIMIT 10;

-- ============================================================================
-- 8. TOP 10 BEST-SELLING PRODUCTS (BY REVENUE)
-- ============================================================================
SELECT 
    Product_ID,
    Product_Category_1,
    COUNT(*) AS Times_Purchased,
    SUM(Purchase) AS Total_Revenue,
    ROUND(AVG(Purchase), 2) AS Avg_Price
FROM black_friday_data
GROUP BY Product_ID, Product_Category_1
ORDER BY Total_Revenue DESC
LIMIT 10;

-- ============================================================================
-- 9. TOP 10 VIP CUSTOMERS (WINDOW FUNCTION RANKING)
-- ============================================================================
WITH Customer_Spend AS (
    SELECT 
        User_ID,
        Gender,
        Age,
        City_Category,
        COUNT(*) AS Total_Orders,
        SUM(Purchase) AS Total_Spent,
        ROUND(AVG(Purchase), 2) AS Avg_Order_Value
    FROM black_friday_data
    GROUP BY User_ID, Gender, Age, City_Category
)
SELECT 
    DENSE_RANK() OVER (ORDER BY Total_Spent DESC) AS Customer_Rank,
    User_ID,
    Gender,
    Age,
    City_Category,
    Total_Orders,
    Total_Spent,
    Avg_Order_Value
FROM Customer_Spend
LIMIT 10;

-- ============================================================================
-- 10. CUSTOMER SPENDING TIERS (SEGMENTATION)
-- ============================================================================
WITH User_Totals AS (
    SELECT 
        User_ID,
        SUM(Purchase) AS Lifetime_Spend
    FROM black_friday_data
    GROUP BY User_ID
)
SELECT 
    CASE 
        WHEN Lifetime_Spend >= 1500000 THEN 'High Spender (1.5M+)'
        WHEN Lifetime_Spend >= 500000 THEN 'Medium Spender (500K - 1.5M)'
        ELSE 'Low Spender (<500K)'
    END AS Spending_Tier,
    COUNT(*) AS Customer_Count,
    SUM(Lifetime_Spend) AS Tier_Revenue,
    ROUND(AVG(Lifetime_Spend), 2) AS Avg_Customer_Spend
FROM User_Totals
GROUP BY Spending_Tier
ORDER BY Tier_Revenue DESC;