USE CreditCardFraudDB;
GO

SELECT
    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    SUM(CASE WHEN Class = 0 THEN 1 ELSE 0 END)
        AS LegitimateTransactions,

    CAST(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10, 4)
    ) AS FraudRatePercentage,

    CAST(
        100.0 * SUM(CASE WHEN Class = 0 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10, 4)
    ) AS LegitimateRatePercentage

FROM dbo.CreditCardTransactionsData;