-- E-Commerce Cart Abandonment & Checkout Funnel Audit (SQL Root Cause Analysis)

-- 1. Executive Funnel KPIs
SELECT 
    COUNT(*) AS Total_Sessions,
    SUM(Order_Completed) AS Completed_Orders,
    SUM(Abandoned_Flag) AS Abandoned_Carts,
    ROUND(100.0 * SUM(Abandoned_Flag) / COUNT(*), 2) AS Abandonment_Rate_Pct,
    ROUND(SUM(CASE WHEN Order_Completed = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Realized_GMV_AED,
    ROUND(SUM(CASE WHEN Abandoned_Flag = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Lost_GMV_AED
FROM checkout_sessions;

-- 2. Device & Customer Segment Matrix
SELECT 
    Device,
    Customer_Type,
    COUNT(*) AS Total_Sessions,
    ROUND(100.0 * SUM(Abandoned_Flag) / COUNT(*), 2) AS Abandonment_Rate_Pct,
    ROUND(AVG(Checkout_Time_Sec), 1) AS Avg_Checkout_Sec,
    ROUND(SUM(CASE WHEN Abandoned_Flag = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Lost_GMV_AED
FROM checkout_sessions
GROUP BY Device, Customer_Type
ORDER BY Abandonment_Rate_Pct DESC;

-- 3. Payment Method & Fee Friction
SELECT 
    Payment_Method,
    COUNT(*) AS Sessions,
    ROUND(AVG(Total_Extra_Fees_AED), 2) AS Avg_Extra_Fees_AED,
    ROUND(100.0 * SUM(Abandoned_Flag) / COUNT(*), 2) AS Abandonment_Rate_Pct,
    ROUND(SUM(CASE WHEN Abandoned_Flag = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Lost_GMV_AED
FROM checkout_sessions
GROUP BY Payment_Method
ORDER BY Abandonment_Rate_Pct DESC;

-- 4. UAE Regional GMV Leakage
SELECT 
    City,
    COUNT(*) AS Total_Sessions,
    ROUND(100.0 * SUM(Abandoned_Flag) / COUNT(*), 2) AS Abandonment_Rate_Pct,
    ROUND(SUM(CASE WHEN Order_Completed = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Realized_GMV_AED,
    ROUND(SUM(CASE WHEN Abandoned_Flag = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Lost_GMV_AED
FROM checkout_sessions
WHERE City != 'Unknown'
GROUP BY City
ORDER BY Lost_GMV_AED DESC;

-- 5. Cart Tier & Coupon Sensitivity
SELECT 
    Cart_Tier,
    Coupon_Applied,
    COUNT(*) AS Sessions,
    ROUND(AVG(Fee_to_Cart_Ratio_Pct), 2) AS Avg_Fee_to_Cart_Pct,
    ROUND(100.0 * SUM(Abandoned_Flag) / COUNT(*), 2) AS Abandonment_Rate_Pct,
    ROUND(SUM(CASE WHEN Abandoned_Flag = 1 THEN Cart_Value_AED ELSE 0 END), 2) AS Lost_GMV_AED
FROM checkout_sessions
GROUP BY Cart_Tier, Coupon_Applied
ORDER BY Cart_Tier, Coupon_Applied DESC;

