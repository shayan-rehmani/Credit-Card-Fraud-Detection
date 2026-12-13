USE CreditCardFraudDB;
GO
SELECT
    CASE
        WHEN Amount = 0 THEN 'Zero Amount'
        WHEN Amount <= 50 THEN '1 - 50'
        WHEN Amount <= 100 THEN '51 - 100'
        WHEN Amount <= 500 THEN '101 - 500'
        WHEN Amount <= 1000 THEN '501 - 1000'
        ELSE 'Above 1000'
    END AS AmountRange,

    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    CAST(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10, 4)
    ) AS FraudRatePercentage

FROM dbo.CreditCardTransactionsData
GROUP BY
    CASE
        WHEN Amount = 0 THEN 'Zero Amount'
        WHEN Amount <= 50 THEN '1 - 50'
        WHEN Amount <= 100 THEN '51 - 100'
        WHEN Amount <= 500 THEN '101 - 500'
        WHEN Amount <= 1000 THEN '501 - 1000'
        ELSE 'Above 1000'
    END
ORDER BY
    MIN(Amount);