-- Total order count for credit card users with max satisfaction score
SELECT 
  SUM(OrderCount) AS TotalOrders 
FROM customer_churn 
WHERE PreferredPaymentMode = 'Credit Card' 
  AND SatisfactionScore = 5;
  
  -- Average satisfaction score of customers who complained
  SELECT 
  ROUND(AVG(SatisfactionScore), 2) AS AvgSatisfaction 
FROM customer_churn 
WHERE ComplaintReceived = 'Yes';

-- Preferred order category among customers who used more than 5 coupons
SELECT 
  PreferredOrderCat, 
  COUNT(*) AS Count 
FROM customer_churn 
WHERE CouponUsed > 5 
GROUP BY PreferredOrderCat 
ORDER BY Count DESC 
LIMIT 1;

-- top 3 preferred order categories with highest average cashback
SELECT 
  PreferredOrderCat, 
  ROUND(AVG(CashbackAmount), 2) AS AvgCashback 
FROM customer_churn 
GROUP BY PreferredOrderCat 
ORDER BY AvgCashback DESC 
LIMIT 3;

-- Preferred payment modes of customers with avg tenure = 10 months and >500 orders
SELECT 
  PreferredPaymentMode 
FROM customer_churn 
WHERE Tenure = 10 
  AND OrderCount > 500;
  
  -- Categorize customers by distance and show churn breakdown
  SELECT 
  CASE 
    WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
    WHEN WarehouseToHome <= 10 THEN 'Close Distance'
    WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
    ELSE 'Far Distance'
  END AS DistanceCategory,
  ChurnStatus,
  COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY DistanceCategory, ChurnStatus;

-- Order details of married customers in Tier 1 with above-average order count
SELECT * 
FROM customer_churn 
WHERE MaritalStatus = 'Married' 
  AND CityTier = 1 
  AND OrderCount > (
    SELECT AVG(OrderCount) FROM customer_churn
  );
  
  








