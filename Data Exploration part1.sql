-- Count of churned and active customers
SELECT 
  ChurnStatus, 
  COUNT(*) AS Count 
FROM customer_churn 
GROUP BY ChurnStatus;

-- Average tenure and total cashback amount of churned customers
SELECT 
  ROUND(AVG(Tenure), 2) AS AvgTenure, 
  SUM(CashbackAmount) AS TotalCashback 
FROM customer_churn 
WHERE ChurnStatus = 'Churned';

-- Percentage of churned customers who complained
SELECT 
  ROUND(
    (SUM(CASE WHEN ComplaintReceived = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
    2
  ) AS Percentage 
FROM customer_churn 
WHERE ChurnStatus = 'Churned';

-- City tier with highest number of churned customers who prefer 'Laptop & Accessory'
SELECT 
  CityTier, 
  COUNT(*) AS Count 
FROM customer_churn 
WHERE ChurnStatus = 'Churned' AND PreferredOrderCat = 'Laptop & Accessory' 
GROUP BY CityTier 
ORDER BY Count DESC 
LIMIT 1;

-- Most preferred payment mode among active customers
SELECT 
  PreferredPaymentMode, 
  COUNT(*) AS Count 
FROM customer_churn 
WHERE ChurnStatus = 'Active' 
GROUP BY PreferredPaymentMode 
ORDER BY Count DESC 
LIMIT 1;

-- Total order amount hike from last year for single customers using mobile phones for ordering
SELECT 
  SUM(OrderAmountHikeFromlastYear) AS TotalHike 
FROM customer_churn 
WHERE MaritalStatus = 'Single' 
  AND PreferredLoginDevice = 'Mobile Phone';
  
  -- Average number of devices registered among UPI users
SELECT 
  ROUND(AVG(NumberOfDeviceRegistered), 2) AS AvgDevices 
FROM customer_churn 
WHERE PreferredPaymentMode = 'UPI';

-- City tier with the highest number of customers
SELECT 
  CityTier, 
  COUNT(*) AS Count 
FROM customer_churn 
GROUP BY CityTier 
ORDER BY Count DESC 
LIMIT 1;

-- Gender that utilized the highest number of coupons
SELECT 
  Gender, 
  SUM(CouponUsed) AS TotalCoupons 
FROM customer_churn 
GROUP BY Gender 
ORDER BY TotalCoupons DESC 
LIMIT 1;

--  Number of customers and max hours spent on app in each order category
SELECT 
  PreferredOrderCat, 
  COUNT(*) AS CustomerCount, 
  MAX(HoursSpentOnApp) AS MaxHours 
FROM customer_churn 
GROUP BY PreferredOrderCat;















