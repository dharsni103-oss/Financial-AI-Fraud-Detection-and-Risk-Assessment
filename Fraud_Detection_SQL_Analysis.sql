USE Financial_AI_Project;
SELECT isFraud,COUNT(*) AS Total_Transactions FROM fraud_detection_cleaned_100k GROUP BY isFraud;
SELECT type,COUNT(*) AS Total_Transactions FROM fraud_detection_cleaned_100k GROUP BY type ORDER BY Total_Transactions DESC;
SELECT SUM(amount) AS Total_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT AVG(amount) AS Average_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT type,COUNT(*) AS Fraud_Count FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;
SELECT SUM(amount) AS Total_Non_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 0;
SELECT MAX(amount) AS Highest_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT MIN(amount) AS Lowest_Fraud_Amount  FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT nameOrig,amount,type FROM fraud_detection_cleaned_100k WHERE isFraud = 1 LIMIT 10;
SELECT  nameDest,amount,type FROM fraud_detection_cleaned_100k  WHERE isFraud = 1 LIMIT 10;
SELECT type,SUM(amount) AS Total_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type ORDER BY Total_Fraud_Amount DESC;
SELECT type,AVG(amount) AS Average_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;
SELECT type,AVG(oldbalanceOrg - newbalanceOrig) AS Average_Balance_Difference FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;
SELECT type,AVG(newbalanceDest - oldbalanceDest) AS Average_Destination_Balance_Change FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;
SELECT type,COUNT(*) AS Total_Transactions FROM fraud_detection_cleaned_100k GROUP BY type ORDER BY Total_Transactions DESC;
SELECT type,MAX(amount) AS Maximum_Amount FROM fraud_detection_cleaned_100k GROUP BY type;
SELECT type,MIN(amount) AS Minimum_Amount FROM fraud_detection_cleaned_100k GROUP BY type;
SELECT type,AVG(amount) AS Average_Amount FROM fraud_detection_cleaned_100k GROUP BY type;
SELECT  step,COUNT(*) AS Fraud_Count FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY step ORDER BY Fraud_Count DESC;
SELECT step,SUM(amount) AS Total_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY step ORDER BY Total_Fraud_Amount DESC;
SELECT nameOrig,nameDest,amount,type FROM fraud_detection_cleaned_100k WHERE isFraud = 1 AND amount > 100000;
SELECT nameOrig,oldbalanceOrg,newbalanceOrig,amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 ORDER BY amount DESC;
SELECT type,step,COUNT(*) AS Fraud_Count FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type, step ORDER BY Fraud_Count DESC LIMIT 20;
SELECT step,AVG(amount) AS Average_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY step ORDER BY step;
SELECT * FROM fraud_detection_cleaned_100k WHERE isFraud = 1 AND oldbalanceOrg = 0;
SELECT * FROM fraud_detection_cleaned_100k WHERE isFraud = 1 AND newbalanceOrig = 0;
SELECT * FROM fraud_detection_cleaned_100k WHERE isFraud = 1 AND oldbalanceDest = 0;
SELECT *FROM fraud_detection_cleaned_100k WHERE isFraud = 1  AND newbalanceDest = 0;
SELECT type,SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS Fraud_Count,SUM(CASE WHEN isFraud = 0 THEN 1 ELSE 0 END) AS Non_Fraud_Count FROM fraud_detection_cleaned_100k GROUP BY type;
SELECT type,COUNT(*) AS Total_Transactions,SUM(isFraud) AS Fraud_Count,ROUND(SUM(isFraud) * 100.0 / COUNT(*), 2) AS Fraud_Percentage FROM fraud_detection_cleaned_100k GROUP BY type;
SELECT
    CASE
        WHEN amount < 100000 THEN 'Below 100K'
        WHEN amount < 500000 THEN '100K - 500K'
        ELSE 'Above 500K'
    END AS Amount_Range,
    COUNT(*) AS Fraud_Count
FROM fraud_detection_cleaned_100k
WHERE isFraud = 1
GROUP BY Amount_Range;
SELECT type,MAX(amount) AS Highest_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type ORDER BY Highest_Fraud_Amount DESC;
SELECT  type,SUM(amount) AS Total_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;
SELECT AVG(amount) AS Average_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT * FROM fraud_detection_cleaned_100k WHERE isFraud = 1 ORDER BY amount DESC LIMIT 1;
SELECT * FROM fraud_detection_cleaned_100k WHERE isFraud = 1 ORDER BY amount ASC  LIMIT 1;
SELECT * FROM fraud_detection_cleaned_100k WHERE isFraud = 1 AND amount > (SELECT AVG(amount)FROM fraud_detection_cleaned_100k WHERE isFraud = 1);
SELECT nameOrig,COUNT(*) AS Fraud_Count FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY nameOrig;
SELECT nameDest,COUNT(*) AS Fraud_Count FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY nameDest;
SELECT nameOrig,nameDest,type,amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 AND amount > 500000;
SELECT isFraud,SUM(amount) AS Total_Amount FROM fraud_detection_cleaned_100k GROUP BY isFraud;
SELECT ROUND(SUM(isFraud) * 100.0 / COUNT(*), 2) AS Overall_Fraud_Percentage FROM fraud_detection_cleaned_100k;
