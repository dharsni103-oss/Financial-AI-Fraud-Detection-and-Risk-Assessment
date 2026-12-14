CREATE DATABASE Financial_AI_Project;
USE Financial_AI_Project;
SELECT COUNT(*) FROM fraud_detection_cleaned_100k;
SELECT * FROM fraud_detection_cleaned_100k LIMIT 10;
SELECT isFraud, COUNT(*) AS Total_Transactions FROM fraud_detection_cleaned_100k GROUP BY isFraud;
SELECT type, COUNT(*) AS Total_Transactions FROM fraud_detection_cleaned_100k GROUP BY type ORDER BY Total_Transactions DESC;
SELECT SUM(amount) AS Total_Fraud_Amount  FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT AVG(amount) AS Average_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT type,COUNT(*) AS Fraud_Count FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type ORDER BY Fraud_Count DESC;
SELECT SUM(amount) AS Total_Non_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 0;
SELECT MAX(amount) AS Highest_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT MIN(amount) AS Lowest_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1;
SELECT nameOrig,amount,type FROM fraud_detection_cleaned_100k WHERE isFraud = 1 LIMIT 10;
SELECT nameDest,amount,type FROM fraud_detection_cleaned_100k WHERE isFraud = 1 LIMIT 10;
SELECT type,SUM(amount) AS Total_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type ORDER BY Total_Fraud_Amount DESC;
SELECT type, AVG(amount) AS Average_Fraud_Amount FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;
SELECT type,AVG(oldbalanceOrg - newbalanceOrig) AS Average_Balance_Difference FROM fraud_detection_cleaned_100k WHERE isFraud = 1 GROUP BY type;

