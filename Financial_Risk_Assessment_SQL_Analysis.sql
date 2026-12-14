USE financial_ai_project;
SHOW TABLES;
DESCRIBE financial_risk_assessment_cleaned;
SELECT COUNT(*) FROM financial_risk_assessment_cleaned;
SELECT * FROM financial_risk_assessment_cleaned LIMIT 10;
SELECT *FROM financial_risk_assessment_cleaned;
SELECT COUNT(*) AS Total_Customers FROM financial_risk_assessment_cleaned;
SELECT `Risk Rating`,COUNT(*) AS Customer_Count FROM financial_risk_assessment_cleaned  GROUP BY `Risk Rating`;
SELECT ROUND(AVG(Income), 2) AS Average_Income FROM financial_risk_assessment_cleaned;
SELECT ROUND(AVG(`Credit Score`), 2) AS Average_Credit_Score FROM financial_risk_assessment_cleaned;
SELECT  MAX(`Loan Amount`) AS Maximum_Loan_Amount  FROM financial_risk_assessment_cleaned;
SELECT  MIN(`Loan Amount`) AS Minimum_Loan_Amount FROM financial_risk_assessment_cleaned;
SELECT `Risk Rating`,ROUND(AVG(`Loan Amount`), 2) AS Average_Loan FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT `Risk Rating`,SUM(Income) AS Total_Income FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT`Risk Rating`,ROUND(AVG(`Assets Value`), 2) AS Average_Assets FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT`Risk Rating`,SUM(`Assets Value`) AS Total_Assets FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT ROUND(AVG(`Number of Dependents`), 2) AS Average_Dependents FROM financial_risk_assessment_cleaned;
SELECT`Number of Dependents`,COUNT(*) AS Customer_Count FROM financial_risk_assessment_cleaned GROUP BY `Number of Dependents` ORDER BY `Number of Dependents`;
SELECT *FROM financial_risk_assessment_cleaned WHERE `Previous Defaults` > 0;
SELECT`Risk Rating`,ROUND(AVG(`Credit Score`), 2) AS Average_Credit_Score FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT`Risk Rating`,MAX(Income) AS Highest_Income FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT *FROM financial_risk_assessment_cleaned WHERE `Loan Amount` > 500000;
SELECT *FROM financial_risk_assessment_cleaned WHERE `Credit Score` < 600;
SELECT`Risk Rating`,SUM(`Previous Defaults`) AS Total_Previous_Defaults FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT
    CASE
        WHEN Income < 30000 THEN 'Low Income'
        WHEN Income < 60000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Income_Range,
    COUNT(*) AS Customer_Count
FROM financial_risk_assessment_cleaned
GROUP BY Income_Range;
SELECT
    CASE
        WHEN `Credit Score` < 600 THEN 'Poor'
        WHEN `Credit Score` < 750 THEN 'Average'
        ELSE 'Good'
    END AS Credit_Category,
    COUNT(*) AS Customer_Count
FROM financial_risk_assessment_cleaned
GROUP BY Credit_Category;
SELECT Income,`Loan Amount`,`Risk Rating` FROM financial_risk_assessment_cleaned WHERE `Loan Amount` > Income;
SELECT ROUND(AVG(`Loan Amount` / NULLIF(Income, 0)), 2) AS Average_Loan_Income_Ratio FROM financial_risk_assessment_cleaned;
SELECT COUNT(*) AS Customers_With_Defaults FROM financial_risk_assessment_cleaned WHERE `Previous Defaults` > 0;
SELECT`Risk Rating`,MAX(`Credit Score`) AS Maximum_Credit_Score FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT`Risk Rating`,MIN(`Credit Score`) AS Minimum_Credit_Score FROM financial_risk_assessment_cleaned  GROUP BY `Risk Rating`;
SELECT`Risk Rating`,ROUND(AVG(`Number of Dependents`), 2) AS Average_Dependents FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT Income,`Assets Value`,`Loan Amount`,`Risk Rating` FROM financial_risk_assessment_cleaned WHERE `Assets Value` > 1000000;
SELECT`Risk Rating`,SUM(`Loan Amount`) AS Total_Loan_Amount FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating`;
SELECT *FROM financial_risk_assessment_cleaned WHERE Income < 30000 AND `Loan Amount` > 500000;
SELECT`Previous Defaults`,COUNT(*) AS Customer_Count FROM financial_risk_assessment_cleaned GROUP BY `Previous Defaults` ORDER BY `Previous Defaults` DESC;
SELECT Income,`Credit Score`,`Loan Amount`,`Risk Rating`FROM financial_risk_assessment_cleaned  ORDER BY Income DESC LIMIT 10;
SELECT * FROM financial_risk_assessment_cleaned WHERE `Risk Rating` = 'High' AND `Credit Score` < 650;
SELECT `Risk Rating`,COUNT(*) AS Total_Customers FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating` ORDER BY Total_Customers DESC;
SELECT ROUND(AVG(Income), 2) AS Average_Income,ROUND(AVG(`Loan Amount`), 2) AS Average_Loan FROM financial_risk_assessment_cleaned;
SELECT COUNT(*) AS No_Default_Customers FROM financial_risk_assessment_cleaned WHERE `Previous Defaults` = 0;
SELECT
    CASE
        WHEN `Credit Score` < 600 THEN 'Poor'
        WHEN `Credit Score` < 750 THEN 'Average'
        ELSE 'Good'
    END AS Credit_Category,
    SUM(`Loan Amount`) AS Total_Loan
FROM financial_risk_assessment_cleaned
GROUP BY Credit_Category;
SELECT * FROM financial_risk_assessment_cleaned WHERE `Risk Rating` = 'High' AND `Previous Defaults` > 0;
SELECT * FROM financial_risk_assessment_cleaned WHERE Income > 60000 AND `Credit Score` >= 750;
SELECT`Risk Rating`,ROUND(AVG(`Assets Value`), 2) AS Average_Assets FROM financial_risk_assessment_cleaned GROUP BY `Risk Rating` ORDER BY Average_Assets DESC;
SELECT
    Income,
    `Loan Amount`,
    `Credit Score`,
    `Risk Rating`
FROM financial_risk_assessment_cleaned
WHERE `Loan Amount` > (
    SELECT AVG(`Loan Amount`)
    FROM financial_risk_assessment_cleaned
);
SELECT
    `Risk Rating`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Income), 2) AS Average_Income,
    ROUND(AVG(`Credit Score`), 2) AS Average_Credit_Score,
    ROUND(AVG(`Loan Amount`), 2) AS Average_Loan
FROM financial_risk_assessment_cleaned
GROUP BY `Risk Rating`;
SELECT
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Income), 2) AS Average_Income,
    ROUND(AVG(`Credit Score`), 2) AS Average_Credit_Score,
    ROUND(AVG(`Loan Amount`), 2) AS Average_Loan,
    ROUND(AVG(`Assets Value`), 2) AS Average_Assets
FROM financial_risk_assessment_cleaned;