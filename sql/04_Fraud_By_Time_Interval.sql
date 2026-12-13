USE CreditCardFraudDB;
GO
SELECT
    Time_Interval,

    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    CAST(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10, 4)
    ) AS FraudRatePercentage

FROM dbo.CreditCardTransactionsData

GROUP BY Time_Interval

ORDER BY Time_Interval;