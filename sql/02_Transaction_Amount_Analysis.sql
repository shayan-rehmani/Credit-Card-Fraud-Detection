USE CreditCardFraudDB;
GO

SELECT
    CASE
        WHEN Class = 1 THEN 'Fraud'
        ELSE 'Legitimate'
    END AS TransactionType,

    COUNT(*) AS TotalTransactions,

    CAST(AVG(Amount) AS DECIMAL(12, 2)) AS AverageAmount,

    CAST(MIN(Amount) AS DECIMAL(12, 2)) AS MinimumAmount,

    CAST(MAX(Amount) AS DECIMAL(12, 2)) AS MaximumAmount,

    CAST(SUM(Amount) AS DECIMAL(15, 2)) AS TotalAmount

FROM dbo.CreditCardTransactionsData
GROUP BY Class
ORDER BY Class;