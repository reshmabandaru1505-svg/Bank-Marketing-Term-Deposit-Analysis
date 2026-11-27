USE BankMarketingDB;
GO

SELECT COUNT(*) AS Total_Records
FROM dbo.BankMarketing;

SELECT TOP 10 *
FROM dbo.BankMarketing;

-- Bank Marketing Analysis: 15 Business SQL Queries
-- Table name: dbo.BankMarketing
-- Target column: y (yes = subscribed, no = not subscribed)


-- 1. Count total records subscribed and not subscribed

SELECT
    y,
    COUNT(*) AS Total_Records
FROM dbo.BankMarketing
GROUP BY y;


-- 2. Calculate the overall subscription percentage

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS Not_Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Percentage
FROM dbo.BankMarketing;


-- 3. Find job categories with the highest subscription rate

SELECT
    job,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY job
ORDER BY Subscription_Rate DESC;


-- 4. Find subscription rates across different age groups

SELECT
    CASE
        WHEN age <= 25 THEN '17-25'
        WHEN age <= 35 THEN '26-35'
        WHEN age <= 45 THEN '36-45'
        WHEN age <= 55 THEN '46-55'
        ELSE '56+'
    END AS Age_Group,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY
    CASE
        WHEN age <= 25 THEN '17-25'
        WHEN age <= 35 THEN '26-35'
        WHEN age <= 45 THEN '36-45'
        WHEN age <= 55 THEN '46-55'
        ELSE '56+'
    END
ORDER BY Subscription_Rate DESC;


-- 5. Find subscription rates by education level

SELECT
    education,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY education
ORDER BY Subscription_Rate DESC;


-- 6. Compare subscription rates by marital status

SELECT
    marital,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY marital
ORDER BY Subscription_Rate DESC;


-- 7. Compare subscription rates by housing and personal loan status

SELECT
    housing,
    loan,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY housing, loan
ORDER BY Subscription_Rate DESC;


-- 8. Compare subscription rates by contact method

SELECT
    contact,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY contact
ORDER BY Subscription_Rate DESC;


-- 9. Find which month has the highest subscription rate

SELECT
    month,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY month
ORDER BY Subscription_Rate DESC;


-- 10. Compare average campaign contacts for subscribed
-- and not-subscribed records

SELECT
    y,
    COUNT(*) AS Total_Records,
    ROUND(AVG(CAST(campaign AS FLOAT)), 2) AS Average_Contacts
FROM dbo.BankMarketing
GROUP BY y;


-- 11. Compare subscription rates by previous campaign outcome

SELECT
    poutcome,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY poutcome
ORDER BY Subscription_Rate DESC;


-- 12. Compare subscription rates by previous contact history

SELECT
    CASE
        WHEN previous = 0 THEN 'No Previous Contacts'
        ELSE 'Previously Contacted'
    END AS Contact_History,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY
    CASE
        WHEN previous = 0 THEN 'No Previous Contacts'
        ELSE 'Previously Contacted'
    END;


-- 13. Compare average economic indicators for yes and no records

SELECT
    y,
    ROUND(AVG([emp.var.rate]), 2) AS Average_Employment_Rate,
    ROUND(AVG([cons.price.idx]), 2) AS Average_Consumer_Price_Index,
    ROUND(AVG([cons.conf.idx]), 2) AS Average_Consumer_Confidence,
    ROUND(AVG(euribor3m), 2) AS Average_Euribor,
    ROUND(AVG([nr.employed]), 2) AS Average_Employment_Count
FROM dbo.BankMarketing
GROUP BY y;


-- 14. Identify promising segments by job, education, and marital status
-- Only include segments containing at least 100 records

SELECT
    job,
    education,
    marital,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Subscription_Rate
FROM dbo.BankMarketing
GROUP BY job, education, marital
HAVING COUNT(*) >= 100
ORDER BY Subscription_Rate DESC;


-- 15. Summarize overall campaign performance and recommendations
-- This query provides the overall subscription result.
-- Use the results of Queries 3-14 to develop further recommendations.

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS Subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS Not_Subscribed,
    ROUND(
        100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Overall_Subscription_Rate
FROM dbo.BankMarketing;