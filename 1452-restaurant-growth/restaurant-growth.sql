SELECT
    visited_on,
    amount,
    ROUND(amount::numeric / 7, 2) AS average_amount
FROM (
    SELECT
        visited_on,
        SUM(SUM(amount)) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS amount
    FROM Customer
    GROUP BY visited_on
) AS daily_sales
WHERE visited_on >= (
    SELECT MIN(visited_on) + INTERVAL '6 days'
    FROM Customer
)
ORDER BY visited_on ASC;