SET SQL_SAFE_UPDATES = 0;

SELECT ROUND(AVG(WarehouseToHome)) 
INTO @avg_wh 
FROM customer_churn 
WHERE WarehouseToHome IS NOT NULL;
UPDATE customer_churn 
SET WarehouseToHome = @avg_wh 
WHERE WarehouseToHome IS NULL;

SELECT ROUND(AVG(HourSpendOnApp)) INTO @avg_hour FROM customer_churn WHERE HourSpendOnApp IS NOT NULL;
UPDATE customer_churn SET HourSpendOnApp = @avg_hour WHERE HourSpendOnApp IS NULL;

SELECT ROUND(AVG(OrderAmountHikeFromlastYear)) INTO @avg_hike FROM customer_churn WHERE OrderAmountHikeFromlastYear IS NOT NULL;
UPDATE customer_churn SET OrderAmountHikeFromlastYear = @avg_hike WHERE OrderAmountHikeFromlastYear IS NULL;

SELECT ROUND(AVG(DaySinceLastOrder)) INTO @avg_days FROM customer_churn WHERE DaySinceLastOrder IS NOT NULL;
UPDATE customer_churn SET DaySinceLastOrder = @avg_days WHERE DaySinceLastOrder IS NULL;

UPDATE customer_churn
SET Tenure = (
    SELECT Tenure FROM (
        SELECT Tenure FROM customer_churn
        WHERE Tenure IS NOT NULL
        GROUP BY Tenure
        ORDER BY COUNT(*) DESC
        LIMIT 1
    ) AS mode_val
)
WHERE Tenure IS NULL;

UPDATE customer_churn
SET CouponUsed = (
    SELECT CouponUsed FROM (
        SELECT CouponUsed FROM customer_churn
        WHERE CouponUsed IS NOT NULL
        GROUP BY CouponUsed
        ORDER BY COUNT(*) DESC
        LIMIT 1
    ) AS mode_val
)
WHERE CouponUsed IS NULL;

UPDATE customer_churn
SET OrderCount = (
    SELECT OrderCount FROM (
        SELECT OrderCount FROM customer_churn
        WHERE OrderCount IS NOT NULL
        GROUP BY OrderCount
        ORDER BY COUNT(*) DESC
        LIMIT 1
    ) AS mode_val
)
WHERE OrderCount IS NULL;

DELETE FROM customer_churn
WHERE WarehouseToHome > 100;

UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

UPDATE customer_churn
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';

UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';


