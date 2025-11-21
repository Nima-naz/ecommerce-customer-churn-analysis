-- Rename PreferedOrderCat to PreferredOrderCat
ALTER TABLE customer_churn
CHANGE PreferedOrderCat PreferredOrderCat VARCHAR(20);

-- Rename HourSpendOnApp to HoursSpentOnApp
ALTER TABLE customer_churn
CHANGE HourSpendOnApp HoursSpentOnApp INT;

-- New Columns
ALTER TABLE customer_churn ADD ComplaintReceived VARCHAR(3);
UPDATE customer_churn
SET ComplaintReceived = CASE WHEN Complain = 1 THEN 'Yes' ELSE 'No' END;

ALTER TABLE customer_churn ADD ChurnStatus VARCHAR(10);
UPDATE customer_churn
SET ChurnStatus = CASE WHEN Churn = 1 THEN 'Churned' ELSE 'Active' END;

ALTER TABLE customer_churn
DROP COLUMN Churn,
DROP COLUMN Complain;


